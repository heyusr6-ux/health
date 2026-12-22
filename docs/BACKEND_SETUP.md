# HELP WHEN SICK backend setup

## Architecture
- **Vercel Functions:** stateless HTTP API endpoints in the repository-root `api/` directory.
- **Supabase:** PostgreSQL, Auth and private Storage.
- **Flutter:** calls the same versioned API; no service-role credentials in the app.
- **AI:** server-side gateway only; provider keys stay in Vercel environment variables.

## API baseline
- `GET /api/v1/health`: confirms that the function is responding.
- `GET /api/v1/readiness`: checks whether Supabase URL and anon key are configured. It does not claim that a live database query succeeded.

## Supabase setup
1. Connect the Supabase app in ChatGPT.
2. Create a dedicated project for HELP WHEN SICK in the intended region.
3. Configure Auth providers and redirect URLs after the public domain is known.
4. Apply `supabase/migrations/0001_initial_health_schema.sql` to the new project.
5. Create a **private** Storage bucket for health records. Add owner-scoped storage policies before enabling uploads.
6. Add `SUPABASE_URL` and `SUPABASE_ANON_KEY` to Vercel Preview and Production environments. Add `SUPABASE_SERVICE_ROLE_KEY` only if a server-side admin task needs it; never expose it to the client.
7. Verify database connectivity with an authenticated server-side query before marking readiness as healthy.

## Security baseline
- Row Level Security is enabled on every patient-owned table.
- Initial policies are owner-only. Family/caregiver sharing must be added with explicit consent and scoped membership policies; do not bypass RLS.
- Health documents must remain in private storage with short-lived signed access.
- Never log access tokens, medical record contents, or secret values.
- Add rate limits, request validation, audit events, retention and deletion workflows before production.
- No diagnosis, prescribing or medication-dose changes through AI.

## Deployment
The Vercel project must use the repository root as its root directory so `api/` functions and root `vercel.json` are discovered. The current static site output is `apps/site`. Deploy only after the GitHub repository has been linked to the Vercel project and required environment variables have been added.

## Current status
- API health and configuration-readiness endpoints: implemented in source.
- Initial database schema and RLS policies: migration drafted; not yet applied to a Supabase project.
- Supabase credentials: not configured.
- Live database connectivity: not yet verified.
- Production authentication, file storage policies, API CRUD routes and integration tests: pending.
