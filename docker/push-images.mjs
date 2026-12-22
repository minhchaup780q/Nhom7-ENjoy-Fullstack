import { execFileSync } from 'node:child_process';
import { readFileSync } from 'node:fs';

const channel = process.argv[2];
if (channel && !['dev', 'main'].includes(channel)) throw new Error('Invalid branch tag');
const { services } = JSON.parse(readFileSync(new URL('../dist/images.yaml', import.meta.url)));
const images = Object.values(services).map(({ image }) => image);
if (!images.length || new Set(images).size !== images.length) throw new Error('Invalid release image list');

function push(image) {
  console.log('Publishing ' + image);
  execFileSync('docker', ['image', 'push', '--quiet', image], { stdio: 'inherit' });
}

const aliases = new Map();
for (const image of images) {
  execFileSync('docker', ['image', 'inspect', '--format', '{{.Id}}', image]);
  if (channel) {
    const alias = image.replace(/-sha-[0-9a-f]{40}$/, '');
    if (alias === image || !alias.endsWith('-' + channel)) throw new Error('Mismatched branch image: ' + image);
    aliases.set(image, alias);
  }
}

// Push the complete commit before changing any tags followed by VPS deployments.
for (const image of images) push(image);
for (const [image, alias] of aliases) {
  execFileSync('docker', ['image', 'tag', image, alias], { stdio: 'inherit' });
  push(alias);
}
