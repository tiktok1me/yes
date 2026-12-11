# tiktokchallengeme

Paid voting platform for the November 2026 competition.

## Current MVP

- 10 contestants
- KSh 1 per vote
- Responsive public voting page
- M-Pesa STK Push integration scaffold
- M-Pesa callback handling
- Local transaction/vote persistence

## Setup

1. Install Node.js 20+.
2. Clone this repository.
3. Run `npm install`.
4. Copy `.env.example` to `.env`.
5. Add your Daraja sandbox credentials to `.env`.
6. Set a publicly reachable callback URL.
7. Run `npm start`.

Never commit `.env`, Consumer Secrets, Passkeys, or other credentials.

## Important

The public page and backend are only the starter MVP. Before production we still need:
- a proper production database,
- authenticated admin dashboard,
- payment reconciliation/idempotency,
- fraud/rate-limit protections,
- HTTPS deployment,
- production Daraja credentials and business shortcode,
- contestant photo management,
- competition start/end controls.



## Permanent storage with Supabase

The app can use Supabase for durable application data and contestant photos. Without the two Supabase environment variables it falls back to local `db.json` storage for local development only.

1. Create a Supabase project.
2. Open the Supabase SQL Editor and run the SQL in `supabase/setup.sql`.
3. In Render, add `SUPABASE_URL` (Project URL), `SUPABASE_SERVICE_ROLE_KEY` (server-side service role key), `SUPABASE_STORAGE_BUCKET=contestant-photos`, and `ADMIN_PASSWORD`.
4. Never put the service role key in browser code or commit it to GitHub.
5. Redeploy the Render service. Confirm the app is using Supabase before relying on it for live votes.

The M-Pesa STK Push and callback implementation is intentionally left unchanged. The existing lowdb data interface now reads/writes through Supabase when configured.
