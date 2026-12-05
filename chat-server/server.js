// Yen chat server. No dependencies: `node server.js`. Railway sets PORT for you.
//
//   GET  /messages?room=<room>&after=<last id>&wait=<seconds>&sid=<session>
//        -> { messages: [{ id, name, userId, text, incog, ts }], online }
//        Waits up to `wait` seconds (max 25) for something newer than `after`. With after=0 it returns recent history.
//   POST /messages   { room, text, name, userId, incog }
//        -> { ok: true, message }
//   GET  /health     -> { ok: true }
//
// Optional environment variables:
//   CHAT_TOKEN     if set, every request must send the same value in an "x-chat-token" header
//   TRUST_PROXY    1 to read the sender's address from proxy headers (on by default on Railway), 0 to never
//   BLOCKED_WORDS  comma separated words to star out
//   HISTORY        messages kept per room (default 100)
const http = require("http");

const PORT = Number(process.env.PORT || 8787);
const TOKEN = process.env.CHAT_TOKEN || "";
const HISTORY = Math.max(10, Number(process.env.HISTORY || 100));
const BLOCKED = (process.env.BLOCKED_WORDS || "").split(",").map((w) => w.trim().toLowerCase()).filter(Boolean);

const MAX_TEXT = 200; // characters
const MAX_NAME = 32;
const MAX_ROOMS = 500;
const RATE = { burst: 5, perSeconds: 10 }; // messages per sender address
const ROOM_RE = /^[A-Za-z0-9_-]{1,40}$/;

let nextId = 1;
const rooms = new Map(); // room -> { messages: [], waiters: Set, seen: Map<sid, time> }
const buckets = new Map(); // address -> { tokens, at }

function getRoom(name) {
  let room = rooms.get(name);
  if (!room) {
    if (rooms.size >= MAX_ROOMS) return null;
    room = { messages: [], waiters: new Set(), seen: new Map() };
    rooms.set(name, room);
  }
  return room;
}

function clean(value, max) {
  // drop control characters, collapse whitespace, cut by characters (not bytes)
  const text = String(value ?? "").replace(/[\p{Cc}\p{Zl}\p{Zp}]/gu, " ").replace(/\p{Bidi_Control}/gu, "").replace(/\s+/g, " ").trim();
  return Array.from(text).slice(0, max).join("");
}

function censor(text) {
  let out = text;
  for (const word of BLOCKED) {
    out = out.replace(new RegExp(word.replace(/[.*+?^${}()|[\]\\]/g, "\\$&"), "gi"), (m) => "*".repeat(m.length));
  }
  return out;
}

function allowed(address) {
  const now = Date.now();
  const b = buckets.get(address) || { tokens: RATE.burst, at: now };
  b.tokens = Math.min(RATE.burst, b.tokens + ((now - b.at) / 1000) * (RATE.burst / RATE.perSeconds));
  b.at = now;
  buckets.set(address, b);
  if (b.tokens < 1) return false;
  b.tokens -= 1;
  return true;
}

// Behind Railway's proxy the socket address is the proxy, so the sender comes from its headers.
// Those headers are only believed when a proxy is known to be in front (anyone can send them otherwise).
const PROXIED = process.env.TRUST_PROXY
  ? process.env.TRUST_PROXY === "1"
  : Boolean(process.env.RAILWAY_ENVIRONMENT || process.env.RAILWAY_PROJECT_ID);

function addressOf(req) {
  if (PROXIED) {
    const real = String(req.headers["x-real-ip"] || "").trim();
    if (real) return real;
    const hops = String(req.headers["x-forwarded-for"] || "").split(",").map((s) => s.trim()).filter(Boolean);
    if (hops.length) return hops[hops.length - 1];
  }
  return req.socket.remoteAddress || "";
}

function online(room) {
  const cutoff = Date.now() - 45000;
  for (const [sid, at] of room.seen) if (at < cutoff) room.seen.delete(sid);
  return room.seen.size;
}

function send(res, status, body) {
  if (res.writableEnded) return;
  res.writeHead(status, { "content-type": "application/json", "cache-control": "no-store" });
  res.end(JSON.stringify(body));
}

function readBody(req, limit) {
  return new Promise((resolve, reject) => {
    let size = 0;
    const chunks = [];
    req.on("data", (c) => {
      size += c.length;
      if (size > limit) { reject(new Error("too large")); req.destroy(); return; }
      chunks.push(c);
    });
    req.on("end", () => resolve(Buffer.concat(chunks).toString("utf8")));
    req.on("error", reject);
  });
}

const server = http.createServer(async (req, res) => {
  const url = new URL(req.url, "http://localhost");
  const address = addressOf(req);

  if (url.pathname === "/health" || url.pathname === "/") return send(res, 200, { ok: true });
  if (url.pathname !== "/messages") return send(res, 404, { ok: false, error: "not found" });
  if (TOKEN && req.headers["x-chat-token"] !== TOKEN) return send(res, 401, { ok: false, error: "wrong chat token" });

  if (req.method === "GET") {
    const name = url.searchParams.get("room") || "global";
    if (!ROOM_RE.test(name)) return send(res, 400, { ok: false, error: "bad room name" });
    const room = getRoom(name);
    if (!room) return send(res, 503, { ok: false, error: "too many rooms" });
    const after = Number(url.searchParams.get("after")) || 0;
    const wait = Math.min(25, Math.max(0, Number(url.searchParams.get("wait")) || 0));
    const sid = clean(url.searchParams.get("sid"), 64);
    if (sid) room.seen.set(sid, Date.now());

    const reply = () => {
      const fresh = after > 0 ? room.messages.filter((m) => m.id > after) : room.messages.slice(-30);
      send(res, 200, { messages: fresh, online: online(room) });
    };
    const hasNew = room.messages.length > 0 && room.messages[room.messages.length - 1].id > after;
    if (hasNew || wait === 0 || after === 0) return reply();

    const waiter = () => { clearTimeout(timer); room.waiters.delete(waiter); reply(); };
    const timer = setTimeout(waiter, wait * 1000);
    room.waiters.add(waiter);
    req.on("close", () => { clearTimeout(timer); room.waiters.delete(waiter); });
    return;
  }

  if (req.method === "POST") {
    if (!allowed(address)) return send(res, 429, { ok: false, error: "Slow down a little." });
    let data;
    try { data = JSON.parse(await readBody(req, 4096)); } catch { return send(res, 400, { ok: false, error: "bad request" }); }
    if (!data || typeof data !== "object") return send(res, 400, { ok: false, error: "bad request" });
    const name = String(data.room || "global");
    if (!ROOM_RE.test(name)) return send(res, 400, { ok: false, error: "bad room name" });
    const text = censor(clean(data.text, MAX_TEXT));
    if (!text) return send(res, 400, { ok: false, error: "empty message" });
    const room = getRoom(name);
    if (!room) return send(res, 503, { ok: false, error: "too many rooms" });

    // incognito messages carry no identity at all
    const incog = data.incog === true;
    const userId = !incog && Number.isSafeInteger(data.userId) && data.userId > 0 ? data.userId : null;
    const message = {
      id: nextId++,
      name: incog || userId === null ? "Anonymous User" : clean(data.name, MAX_NAME) || "Unknown",
      userId,
      text,
      incog: incog || userId === null,
      ts: Math.floor(Date.now() / 1000),
    };
    room.messages.push(message);
    if (room.messages.length > HISTORY) room.messages.splice(0, room.messages.length - HISTORY);
    for (const waiter of [...room.waiters]) waiter();
    return send(res, 200, { ok: true, message });
  }

  send(res, 405, { ok: false, error: "method not allowed" });
});

// forget idle senders and empty rooms
setInterval(() => {
  const now = Date.now();
  for (const [address, b] of buckets) if (now - b.at > 60000) buckets.delete(address);
  for (const [name, room] of rooms) {
    const last = room.messages[room.messages.length - 1];
    if (room.waiters.size === 0 && online(room) === 0 && (!last || now / 1000 - last.ts > 6 * 3600)) rooms.delete(name);
  }
}, 60000).unref();

server.listen(PORT, () => console.log(`Yen chat server listening on ${PORT}`));
