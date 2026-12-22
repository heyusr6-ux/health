# API contract — v1

Base path: `/api/v1`

## Health
`GET /health`
- 200: API function is responding.
- Response: `status`, `service`, `version`, `timestamp`.
- No personal or medical data is returned.

## Readiness
`GET /readiness`
- 200: required Supabase environment variable names are present.
- 503: backend environment configuration is incomplete.
- This is a configuration check, not a live database connectivity test.

## Planned authenticated resources
All future endpoints require a verified user access token and must enforce owner/family access in the database:
- `/profiles`
- `/family-members`
- `/medicines`
- `/medication-logs`
- `/health-records`
- `/followups`
- `/emergency-medical-id`
- `/vaccinations`

Do not expose CRUD routes until authentication, schema validation, authorization, RLS and audit behaviour are tested.
