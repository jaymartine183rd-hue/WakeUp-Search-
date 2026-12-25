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

CREATORADMIN ACCOUNT
- Your existing Supabase Auth account has been linked to the CreatorAdmin role.
- The website configuration now points to that account's email. The email is visible in the public configuration file; the password is not.
- Sign in at /admin.html using the CreatorAdmin username shown on the page and the password for your existing Supabase Auth account.
- The dashboard checks the CreatorAdmin authorization before showing search records.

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
