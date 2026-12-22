export default {
  async fetch(request: Request) {
    if (request.method !== "GET") {
      return Response.json(
        { error: "method_not_allowed", message: "Use GET for this endpoint." },
        { status: 405, headers: { Allow: "GET", "Cache-Control": "no-store" } },
      );
    }

    const databaseConfigured = Boolean(
      process.env.SUPABASE_URL && process.env.SUPABASE_ANON_KEY,
    );

    return Response.json(
      {
        status: databaseConfigured ? "ready_for_database_integration" : "configuration_required",
        checks: {
          api: "ok",
          databaseEnvironment: databaseConfigured ? "configured" : "missing",
        },
        note: "This endpoint checks configuration presence only; it does not verify a live database connection.",
      },
      {
        status: databaseConfigured ? 200 : 503,
        headers: { "Cache-Control": "no-store" },
      },
    );
  },
};
