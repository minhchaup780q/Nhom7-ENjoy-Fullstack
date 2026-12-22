// Validate without printing credentials. Node 22, no project dependencies.
import { readFileSync } from 'node:fs';
import { parseEnv } from 'node:util';

const root = new URL('../', import.meta.url);
const read = name => parseEnv(readFileSync(new URL(name, root), 'utf8'));
const template = read('.env.example');
const env = { ...read('.env'), ...process.env };
const errors = [];
for (const [name, value] of Object.entries(template)) {
  if (value && !env[name]?.trim()) errors.push('Missing setting: ' + name);
}
for (const name of ['MARIADB_ROOT_PASSWORD', 'ENJOY_DB_PASSWORD', 'REDIS_PASSWORD', 'RABBITMQ_PASSWORD', 'JWT_SIGNER_KEY']) {
  if (!env[name]?.trim()) errors.push('Missing secret: ' + name);
}
if (Buffer.byteLength(env.JWT_SIGNER_KEY ?? '') < 64) errors.push('JWT_SIGNER_KEY must be at least 64 bytes');
for (const name of ['RABBITMQ_USER', 'RABBITMQ_PASSWORD']) {
  if (!/^[a-zA-Z0-9._~-]+$/.test(env[name] ?? '')) errors.push(name + ' must be safe in an AMQP URL');
}
for (const name of ['WEB_PORT', 'ADMIN_PORT', 'MAIL_PORT']) {
  if (!/^[0-9]+$/.test(env[name]) || Number(env[name]) < 1 || Number(env[name]) > 65535) errors.push('Invalid ' + name);
}
if (Number(env.ADMIN_PORT) === Number(env.WEB_PORT)) errors.push('WEB_PORT and ADMIN_PORT must be different');
for (const name of ['WEB_ORIGIN', 'ADMIN_ORIGIN']) {
  try {
    const url = new URL(env[name]);
    if (!['http:', 'https:'].includes(url.protocol) || url.origin !== env[name]) throw new Error();
  } catch { errors.push(name + ' must be an HTTP(S) origin without a trailing slash'); }
}
if (Boolean(env.AWS_ACCESS_KEY_ID) !== Boolean(env.AWS_SECRET_ACCESS_KEY) ||
    (env.AWS_SESSION_TOKEN && !env.AWS_ACCESS_KEY_ID)) errors.push('Incomplete AWS credentials');
if (!env.AWS_ACCESS_KEY_ID) console.warn('S3 requires a role or credentials on the host.');
if (!env.MAIL_USERNAME || !env.MAIL_PASSWORD) console.warn('SMTP incomplete: OTP and email invitations unavailable.');
if (!env.GEMINI_API_KEY) console.warn('Gemini disabled. Local grammar lookup is available.');
else if (!['127.0.0.1', '::1'].includes(env.BIND_IP)) console.warn('Check public access to Gemini before exposing the gateway.');
if (errors.length) {
  for (const error of errors) console.error(error);
  process.exitCode = 1;
} else console.log('All required startup settings are present.');
