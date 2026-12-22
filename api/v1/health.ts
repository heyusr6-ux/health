export default {
  async fetch(request: Request) {
    if (request.method !== "GET") {
      return Response.json(
        { error: "method_not_allowed", message: "Use GET for this endpoint." },
        { status: 405, headers: { Allow: "GET", "Cache-Control": "no-store" } },
      );
    }

    return Response.json(
      {
        status: "ok",
        service: "help-when-sick-api",
        version: "0.1.0",
        timestamp: new Date().toISOString(),
      },
      { headers: { "Cache-Control": "no-store" } },
    );
  },
};
