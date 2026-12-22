import { randomBytes } from 'node:crypto';
import { readFileSync, writeFileSync } from 'node:fs';

const root = new URL('../', import.meta.url);
const template = readFileSync(new URL('.env.example', root), 'utf8');
const required = ['MARIADB_ROOT_PASSWORD', 'ENJOY_DB_PASSWORD', 'REDIS_PASSWORD', 'RABBITMQ_PASSWORD', 'JWT_SIGNER_KEY'];
const output = template.replace(/^(\w+)=(?=\r?$)/gm, (line, key) =>
  required.includes(key) ? key + '=' + randomBytes(32).toString('hex') : line
);
writeFileSync(new URL('.env', root), output, { flag: 'wx', mode: 0o600 });
console.log('Created .env. Review origins, SMTP, Google OAuth and AWS settings before deploying.');
