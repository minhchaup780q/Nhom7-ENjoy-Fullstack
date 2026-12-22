// Run with Node 22: node --env-file=.env docker/smoke.mjs
import assert from 'node:assert/strict';
import { setTimeout as delay } from 'node:timers/promises';

const web = process.argv[2] || 'http://127.0.0.1:' + process.env.WEB_PORT;
const admin = process.argv[3] || 'http://127.0.0.1:' + process.env.ADMIN_PORT;
async function check(base, path, status, options = {}) {
  const url = new URL(path, base);
  // Eureka may still be refreshing individual routes after the gateway becomes healthy.
  const deadline = Date.now() + 60000;
  let response;
  do {
    response = await fetch(url, { ...options, signal: AbortSignal.timeout(15000) });
    if (![502, 503, 504].includes(response.status) || Date.now() >= deadline) break;
    await response.body?.cancel();
    await delay(3000);
  } while (true);
  assert.equal(response.status, status, url.href);
  console.log(response.status, url.href);
  return response;
}

for (const base of [web, admin]) {
  const home = await check(base, '/', 200);
  assert.match(await home.text(), /<script[^>]+src="\/assets\//);
  await check(base, '/healthz', 200);
  await check(base, '/api/user/internal/count', 404);
  await check(base, '/api/progress/stats', 401);
  const placement = await check(base, '/api/placement-test/content', 200);
  assert.ok(await placement.json());
}

const handshake = await check(web, '/socket.io/?EIO=4&transport=polling', 200);
assert.match(await handshake.text(), /^0\{"sid":/);
// Empty forms should reach FastAPI and fail its input validation.
for (const path of ['/api/v1/speech/assess', '/api/v1/object/detect']) {
  await check(web, path, 422, { method: 'POST' });
}
if (process.env.CHECK_CHATBOT === '1') {
  const grammar = await check(web, '/api/v1/chatbot/grammar-random?topic=animals&words=dog&count=1', 200);
  assert.ok((await grammar.json()).data?.reply?.trim());
}
console.log('ENjoy smoke checks passed.');
