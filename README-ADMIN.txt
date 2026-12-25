WAKEUP CREATOR ADMIN — SETUP
=============================

IMPORTANT PRIVACY DESIGN
- Search history is recorded only when a visitor explicitly checks the consent box.
- Visitors can search without opting in; those searches are not saved in the creator dashboard.
- The dashboard shows query text and timestamp, not IP addresses, device identifiers,
  account identities, or browsing history.
- Tell visitors what is collected, why, and how long it is retained. Add a contact
  method and retention policy before making the site public.
- Do not collect passwords, sensitive personal details, or searches about other people.
- Do not use this dashboard to identify or profile visitors.

WHY A BACKEND IS REQUIRED
GitHub Pages is static hosting and cannot securely store shared site-wide history or
authenticate a privileged administrator by itself. This upgrade uses Supabase's
free tier as a database and authentication backend. Free-plan limits and availability
can change; check Supabase pricing before launch. This does not promise unlimited use.

SETUP
1. Create a Supabase project: https://supabase.com/
2. In Supabase -> SQL Editor, paste and run supabase-schema.sql.
3. In Supabase -> Project Settings -> API, copy the Project URL and anon/publishable key.
   NEVER copy the service_role/secret key into website files.
4. Open wakeup-config.js and replace:
   YOUR_SUPABASE_PROJECT_URL
   YOUR_SUPABASE_ANON_OR_PUBLISHABLE_KEY
   YOUR_ADMIN_AUTH_EMAIL
5. In Supabase -> Authentication -> Users, create an administrator user with an email
   you control and a strong unique password. Set email confirmation as required by your
   security preference, and complete verification if enabled.
6. In Supabase -> SQL Editor, find the admin user's UUID in Authentication -> Users
   and run this statement, replacing the UUID:
     insert into public.wakeup_admins (user_id, username)
     values ('PASTE-ADMIN-USER-UUID-HERE', 'creatorAdmin');
   This is the only step that grants dashboard read access. Do not let public visitors
   create rows in wakeup_admins.
7. Upload all files in this folder to the root of your GitHub Pages repository:
   index.html, manifest.webmanifest, sw.js, icon.svg, README.txt,
   wakeup-config.js, admin.html, supabase-schema.sql, README-ADMIN.txt.
8. Visit your website and test:
   - Search without checking the consent box: no row should be recorded.
   - Check the box and search: one row should appear in the admin dashboard.
   - Visit /admin.html and sign in using username creatorAdmin and the password
     for the configured Supabase Auth email.
9. Test from a second device/browser to confirm site-wide records are visible.

ADMIN LOGIN
The dashboard displays the username creatorAdmin. Supabase Auth uses the email
configured as ADMIN_LOGIN_EMAIL under the hood. The password is never embedded in
the site source.

RETENTION
Decide a retention period (for example 30 or 90 days) and delete older records
regularly. You can delete records from Supabase Table Editor or add a scheduled
cleanup process later. Do not retain search logs indefinitely without a clear need.

SECURITY
- The Supabase anon/publishable key is intended for browser use only with correct RLS.
- Never put service_role, secret keys, or database passwords in JavaScript.
- Keep the admin email account secure and enable MFA where available.
- Public insert can be spammed by bots. For a public launch with meaningful traffic,
  add a server-side Edge Function with rate limiting and CAPTCHA/abuse controls.
- This starter setup is suitable for a small prototype, not a hardened high-traffic
  public service. Have the policies reviewed before collecting real visitor data.
