// Generate the build tags and the pull-only VPS manifest from the same Compose model.
import { execFileSync } from 'node:child_process';
import { copyFileSync, mkdirSync, readFileSync, writeFileSync } from 'node:fs';
import { dirname, resolve } from 'node:path';
import { fileURLToPath } from 'node:url';
import { parseEnv } from 'node:util';

const root = fileURLToPath(new URL('../', import.meta.url));
const [repo, tag, channel] = process.argv.slice(2);
if (channel && !['dev', 'main'].includes(channel)) throw new Error('Invalid branch tag');
if (!/^(?:127\.0\.0\.1:\d{2,5}\/)?[a-z0-9][a-z0-9_-]*\/[a-z0-9][a-z0-9._-]*$/.test(repo ?? '') ||
    !/^[A-Za-z0-9_][A-Za-z0-9_.-]{0,89}$/.test(tag ?? '')) {
  throw new Error('Usage: node docker/package-vps.mjs <dockerhub-namespace/repository> <version> [dev|main]');
}

// Keep the placeholders intact. Never read credentials from the developer's .env.
const raw = execFileSync('docker', [
  'compose', '--env-file', '.env.example', '-f', 'compose.aws.yaml', 'config',
  '--format', 'json', '--no-interpolate', '--no-normalize', '--no-env-resolution', '--no-path-resolution',
], { cwd: root, encoding: 'utf8' });
const config = JSON.parse(raw);
const template = parseEnv(readFileSync(resolve(root, '.env.example'), 'utf8'));
for (const [, name] of raw.matchAll(/\$\{([A-Z_][A-Z_0-9]*)/g)) {
  if (!(name in template)) throw new Error('Missing from .env.example: ' + name);
}
for (const key of Object.keys(config)) {
  if (key.startsWith('x-')) delete config[key];
}
// Keep development volumes separate from the existing enjoy-aws production stack.
if (channel === 'dev') config.name = 'enjoy-dev';
const images = {};
for (const [service, spec] of Object.entries(config.services)) {
  if (!spec.build) continue; // Never republish upstream Redis, RabbitMQ or MariaDB.
  const prefix = repo + ':' + service + '-';
  images[service] = { image: prefix + tag };
  // The runner tests the pinned tag. On a VPS the branch alias is the default.
  spec.image = prefix + (channel ? '${ENJOY_VERSION:-' + channel + '}' : tag);
  delete spec.build;
}
if (Object.keys(images).length === 0) throw new Error('No buildable services found');
const out = resolve(root, 'dist/vps');
for (const path of [
  '.env.example', 'docker/init-env.mjs', 'docker/check-env.mjs', 'docker/smoke.mjs',
  'docker/mariadb/01-databases.sql', 'docs/DOCKER_HUB.md',
]) {
  const dest = resolve(out, path);
  mkdirSync(dirname(dest), { recursive: true });
  copyFileSync(resolve(root, path), dest);
}

// JSON is also valid YAML. The overlay only lists our images, so publishing is scoped to them.
writeFileSync(resolve(root, 'dist/images.yaml'), JSON.stringify({ services: images }, null, 2) + '\n');
writeFileSync(resolve(out, 'compose.yaml'), JSON.stringify(config, null, 2) + '\n');
console.log('VPS manifest generated for', repo, tag, '(' + Object.keys(images).length + ' images)');
