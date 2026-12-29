// Node 25+ removed SlowBuffer, but jsonwebtoken still loads an old package
// (buffer-equal-constant-time) that reads SlowBuffer.prototype and crashes.
// This must be imported before anything that loads jsonwebtoken.

// eslint-disable-next-line @typescript-eslint/no-require-imports
const bufferModule = require('buffer');

if (!bufferModule.SlowBuffer) {
  bufferModule.SlowBuffer = bufferModule.Buffer;
}
