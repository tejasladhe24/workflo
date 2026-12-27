import { Hono } from "hono";

const app = new Hono();

app.get("/health", (c) =>
  c.json({ service: "ai-worker", status: "ok", timestamp: new Date().toISOString() })
);

const port = Number(process.env.PORT ?? 4001);
console.log(`[ai-worker] listening on http://localhost:${port}`);

export default {
  port,
  fetch: app.fetch,
};
