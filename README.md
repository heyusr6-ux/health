# HELP WHEN SICK

A health companion product for Bangladesh, designed to support everyday health management, medication adherence, care coordination, and access to healthcare services.

## Product surfaces

- Patient mobile app (Flutter)
- Public website and doctor directory
- Admin dashboard
- Future doctor and pharmacy portals

## Design source of truth

The supplied **HELP WHEN SICK – Design System & Home Dashboard** contains the existing 49-screen visual reference. The existing screens are to be preserved as the baseline; additions must extend the same visual language rather than replace it with a new template.

Core screen groups:
- Design system and home dashboard
- Doctor discovery, emergency SOS, vitals, family/refills
- Medicine list, add medicine, medicine details
- Prescription scanner and review
- Appointment booking
- Dark home and empty/error states
- Onboarding, splash, login/signup
- AI chat and voice assistant
- Symptom tracker and daily check-in
- Drug interaction checker and medicine information
- Recovery progress, health reports, notification history
- Reminder settings, user profile, app settings, privacy/security
- Admin login, dashboard, users, doctors, doctor editing
- Admin medicine database, reports, notifications, settings, AI settings
- Public website home, doctors, download, privacy
- Pharmacy finder, blood donor finder, consent

## Design and implementation principles

- Preserve the supplied screens and their information hierarchy.
- Extend components, typography, spacing, color tokens, and interaction patterns consistently.
- Responsive layouts for mobile, tablet, and desktop.
- Accessible contrast, keyboard support, clear focus states, and useful empty/loading/error states.
- Avoid fake functionality: label integrations and backend-dependent features clearly until implemented.
- Keep health information private; use least-privilege access and explicit consent.

## Planned additions

Family Health Vault, health trends, medicine stock manager, follow-up tracking, emergency medical ID, caregiver dashboard, AI report explainer, medicine safety checks, offline health wallet, vaccine tracker, pregnancy/child health modules, health expenses, and hospital/emergency finder.

## Safety boundary

The product supports health organization and education. It must not present AI output as a diagnosis or replace a licensed clinician. Emergency symptoms must be routed to appropriate urgent care guidance.
