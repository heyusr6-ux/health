# Product roadmap

## Phase 0 — Design preservation
- Preserve the 49 supplied screens as the design baseline.
- Extract reusable tokens, typography, components, spacing, navigation, and responsive rules.
- Build a screen-by-screen implementation checklist and compare rendered screens against the reference.
- Keep the original design reference available in the repository.

## Phase 1 — Core app shell
- Patient app navigation and responsive web preview.
- Authentication and consent flow.
- Home dashboard, profile, settings, notification center.
- Shared UI primitives, form validation, loading/empty/error states.

## Phase 2 — Daily health workflows
- Medicine schedule, offline reminders, medicine stock and refill tracking.
- Prescription capture, OCR review, report vault.
- Vitals, daily check-in, symptom history, recovery trends.
- Follow-up reminders and appointment workflow.

## Phase 3 — Care network
- Family Health Vault and caregiver permissions.
- Doctor directory and verification workflow.
- Pharmacy finder and medicine availability.
- Blood donor finder and emergency medical ID.

## Phase 4 — AI assistance
- AI chat and voice experience.
- AI report explainer and medicine safety information.
- Backend-only AI credentials, rate limits, safety policy, and audit controls.
- AI must not diagnose, prescribe, or change dosage.

## Phase 5 — Admin and public services
- Admin users, doctors, medicine catalog, reports, notifications, AI settings.
- Public website, doctor directory, app download, privacy pages.
- Doctor and pharmacy portals after core workflows stabilize.

## Phase 6 — Production readiness
- Security review, access control, encryption, backup/restore, deletion/export.
- Accessibility and device testing.
- Bangladesh regulatory and Google Play health-policy review.
- Monitoring, incident response, and staged rollout.

## Delivery rule
Each feature is complete only when its UI, states, validation, permissions, backend contract, tests, and documentation are in place. Never present demo data or a placeholder action as a working integration.
