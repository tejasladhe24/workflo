import { Hono } from "hono";

const app = new Hono();

app.get("/health", (c) =>
  c.json({ service: "control-plane", status: "ok", timestamp: new Date().toISOString() })
);

app.post("/v1/runs", async (c) => {
  const idempotencyKey = c.req.header("Idempotency-Key");
  if (!idempotencyKey) {
    return c.json({ error: "Idempotency-Key header is required" }, 400);
  }
  const body = await c.req.json();
  return c.json(
    {
      runId: crypto.randomUUID(),
      status: "QUEUED",
      idempotencyKey,
      workflowId: body.workflowId ?? "default",
    },
    202
  );
});

const port = Number(process.env.PORT ?? 4000);
console.log(`[control-plane] listening on http://localhost:${port}`);

export default {
  port,
  fetch: app.fetch,
};
