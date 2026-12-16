# Schorlashipppp — Scholarship Command Center

A responsive scholarship tracker built with React + Vite, Framer Motion, Supabase-ready schema, and a Google Calendar OAuth integration entry point.

## Included
- Overview dashboard with deadline radar, progress and next actions
- Manually add/edit/delete scholarship opportunities
- Timeline ordered by application deadline
- Monthly deadline calendar
- Application status pipeline, search and filters
- Reusable document checklist
- Progress analytics and personal research notes
- Export individual deadline events as `.ics` calendar files (includes a 7-day display alarm)
- Local browser persistence, so the demo works before connecting a database
- Adaptive-ready theme setting and responsive layout
- Google OAuth entry point (requires your own Google Cloud OAuth client configuration)

## Run locally
1. Install Node.js 20+.
2. Extract the project and open a terminal in this folder.
3. Run `npm install`
4. Copy `.env.example` to `.env` and fill only the values you have configured.
5. Run `npm run dev`
6. Open the local URL printed by Vite (usually `http://localhost:5173`).

You can use the site without Supabase or Google credentials. Scholarship data, checklist and notes are stored in this browser's local storage in demo mode.

## Google Calendar connection setup
The project includes Google Identity Services OAuth, Google Calendar event creation/update, and `.ics` export. To enable the OAuth button:
1. Create/select a project in Google Cloud Console.
2. Configure the OAuth consent screen and add your own account as a test user while the app is in testing.
3. Create an OAuth 2.0 Client ID of type **Web application**.
4. Add your local origin (for example `http://localhost:5173`) to Authorized JavaScript origins.
5. Add the exact redirect URI (for example `http://localhost:5173`) to Authorized redirect URIs.
6. Put the client ID in `VITE_GOOGLE_CLIENT_ID` and redirect URI in `VITE_GOOGLE_REDIRECT_URI`.
7. Restart the Vite dev server.

**Security / production note:** the current browser implementation requests a short-lived access token using Google Identity Services, then creates or updates deadline events in the primary calendar. The token stays in session storage and is not persisted to the database. Reconnect when it expires. Do not put a Google client secret in a Vite `VITE_` variable. For a production-grade integration, consider a backend-managed OAuth Authorization Code + PKCE flow, secure refresh-token handling, duplicate reconciliation for deleted scholarships, and clearer per-event sync status. Google may require OAuth consent-screen verification before broad public use.

## Supabase setup
1. Create a Supabase project.
2. Open SQL Editor and run `supabase/schema.sql`.
3. Copy Project URL and anon/public key into `.env`.
4. The current app uses local browser persistence for immediate usability. Supabase client and secure schema are included as the next integration layer; authenticated CRUD sync still needs to be wired before multi-device persistence is active.

Never expose the Supabase service-role key in browser code. Keep Row Level Security enabled.

## Reminders
- Each exported `.ics` event contains a 7-day display alarm. Calendar apps decide how to display alerts.
- Browser notifications are not yet scheduled in the background. Reliable reminders while the site is closed require a backend scheduler (for example Supabase Edge Functions + scheduled invocation) and an email/push delivery provider.
- Dates and deadlines should be verified against each official scholarship call before relying on them.

## Deploy to Vercel
1. Push this folder to a private or public GitHub repository.
2. In Vercel, import the repository.
3. Framework preset: Vite. Build command: `npm run build`. Output directory: `dist`.
4. Add the environment variables from `.env.example` in Vercel Project Settings.
5. Deploy. After deployment, add the production domain to Google OAuth authorized origins and redirect URIs.
6. Redeploy after changing environment variables.

## Starter scholarship records
The initial records are examples based on the shortlist discussed earlier. They are editable and removable. They are not a substitute for checking current official calls, programme entry requirements, exact deadlines, or eligibility.
