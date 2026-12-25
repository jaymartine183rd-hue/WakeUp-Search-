// WakeUp public browser configuration.
// Supabase anon/publishable key is designed for browser use when Row Level Security is enabled.
// NEVER put a Supabase service_role key or database password in this file.
window.WAKEUP_CONFIG = {
  SUPABASE_URL: "YOUR_SUPABASE_PROJECT_URL",
  SUPABASE_ANON_KEY: "YOUR_SUPABASE_ANON_OR_PUBLISHABLE_KEY",
  // Admin username is creatorAdmin. Set this to the email address of the
  // Supabase Auth user you create for the administrator.
  ADMIN_LOGIN_EMAIL: "YOUR_ADMIN_AUTH_EMAIL"
};
