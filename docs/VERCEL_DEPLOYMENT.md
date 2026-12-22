# Vercel deployment

## Deployment target
- Git repository: `heyusr6-ux/health`
- Production branch: `main`
- Vercel project root: repository root
- Framework preset: Other
- Build command: leave empty
- Output directory: `apps/site` (also declared in the root `vercel.json`)
- Install command: leave empty

## Connect the project
1. Connect the Vercel integration in ChatGPT when prompted.
2. In Vercel, import `heyusr6-ux/health` as a new project.
3. Keep the project root at the repository root so Vercel reads `vercel.json`.
4. Deploy the first preview and inspect the homepage, mobile navigation, and the Doctors, App and Privacy pages.
5. Assign a production domain only after the preview is reviewed.

## Current site routes
- `/` — public product homepage
- `/doctors` — doctor directory status page
- `/download` — app availability page
- `/privacy` — development-stage privacy principles

## Release safeguards
- Do not publish a fake doctor directory, fake reviews, or an unofficial APK link.
- Replace the development-stage privacy overview with a legally reviewed policy before collecting personal information.
- Add production API secrets only as Vercel environment variables; never commit credentials.
- Configure preview and production environment variables separately.
- A successful Vercel deployment does not mean the health platform backend, authentication, medical data storage, or app workflows are production-ready.
