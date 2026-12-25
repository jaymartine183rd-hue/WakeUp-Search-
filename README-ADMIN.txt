WAKEUP CREATOR ADMIN — SETUP
=============================

PRIVACY / DATA COLLECTION
- The search page shows a short notice before visitors search.
- Search terms, timestamps, request IP address, and available browser/device headers are recorded automatically.
- Creator Admin can view and export those records.
- Do not collect or retain passwords or sensitive personal information. Publish a retention period and a contact method before launch, and follow applicable privacy laws.

WHAT IS ALREADY CONFIGURED
- Supabase project URL and publishable key are filled in wakeup-config.js.
- The search_logs and wakeup_admins tables and admin-only read policy have been applied to your Supabase project.
- The record-search Edge Function is deployed. It accepts public search requests, validates query length, and applies a basic per-IP rate limit.
- The service-role key stays on Supabase and is not included in this package.

ONE-TIME ADMIN SETUP
1. In Supabase Dashboard, open Authentication -> Users and create an account using an email you control and a strong password. Complete email verification if enabled.
2. Copy that user's UUID from the Users list.
3. Open SQL Editor and run this statement, replacing the UUID with the one you copied:
   insert into public.wakeup_admins (user_id, username)
   values ('PASTE-ADMIN-USER-UUID-HERE', 'creatorAdmin');
   Do not add public visitors to this table.
4. Edit wakeup-config.js and replace YOUR_ADMIN_AUTH_EMAIL with that account's email. Do not put the password in the file.

PUBLISH UPDATED WEBSITE
1. Replace the existing repository files with the files in this package.
2. Keep all files at the repository root, as before.
3. Wait for GitHub Pages to finish deploying, then open the site and perform a test search.
4. Open /admin.html and sign in using creatorAdmin and the password for the configured Supabase Auth email.
5. Confirm the test search appears with its timestamp and request metadata.

IMPORTANT
- This package does not configure GitHub Pages automatically.
- IP and browser/device data can be personal data. The notice is a minimum disclosure, not a substitute for a complete privacy policy, lawful basis, retention/deletion process, or jurisdiction-specific legal review.
- IP addresses can be missing or altered by proxies; browser headers are approximate and do not uniquely identify a person.
- Public Edge Function endpoint includes a basic rate limit, not enterprise-grade abuse prevention.
- Never put a Supabase service-role/secret key or database password in browser files.
