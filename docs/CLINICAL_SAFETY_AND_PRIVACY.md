# Clinical Safety, Privacy & Review Requirements

These requirements apply to every user-facing feature and AI-generated response in HELP WHEN SICK.

## Non-diagnostic, explanatory assistance
- Do not diagnose conditions, prescribe treatment, or replace clinical judgment.
- Explain information in plain language and describe general purposes (for example, what a medicine is commonly used for).
- Do not tell users to start, stop, or change medication based on AI output.

## Mandatory disclaimer
Every user-facing result must clearly display:
**ডাক্তারের পরামর্শের বিকল্প নয়**

## Prescription and dosage safety
- Treat OCR and handwritten prescription interpretation as uncertain unless verified.
- Never guess unclear medicine names, strengths, or doses.
- When confidence is low, show:
  **নিশ্চিত নয়, ডাক্তার বা ফার্মেসিতে জিজ্ঞাসা করুন**
- Do not calculate or recommend a dose from an ambiguous prescription.

## Patient privacy and consent
- Obtain informed user consent before processing or storing patient images, prescriptions, or reports.
- Collect and retain only what is necessary for the requested task.
- Apply short retention periods and delete uploaded images/reports when no longer needed.
- Restrict access to the patient and explicitly authorized people; enforce authorization server-side.
- Do not expose sensitive health data in logs, analytics, public URLs, or error messages.

## Clinical review before launch
- Have a qualified doctor or pharmacist review representative outputs before public release.
- Record reviewer feedback, corrections, and approval status.
- Clearly communicate that AI output is informational and may contain errors.

## Release gate
No feature involving medicine names, prescriptions, dosage, or health-report interpretation should be considered production-ready until its safety behavior, consent flow, access controls, and clinician review have been tested.
