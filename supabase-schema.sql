-- WakeUp search history and Creator Admin access.
-- This matches the migration already applied to the WakeUp Supabase project.
create table if not exists public.search_logs (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  query text not null check (char_length(query) between 1 and 500),
  source text not null default 'wakeup-web',
  ip_address text,
  user_agent text,
  sec_ch_ua text,
  sec_ch_ua_platform text,
  sec_ch_ua_mobile text
);
create index if not exists search_logs_created_at_idx on public.search_logs (created_at desc);
create index if not exists search_logs_ip_created_at_idx on public.search_logs (ip_address, created_at desc);
alter table public.search_logs enable row level security;
revoke all on public.search_logs from anon, authenticated;
grant select on public.search_logs to authenticated;
grant insert, select on public.search_logs to service_role;

create table if not exists public.wakeup_admins (
  user_id uuid primary key references auth.users(id) on delete cascade,
  username text not null unique check (username = 'creatorAdmin')
);
alter table public.wakeup_admins enable row level security;
revoke all on public.wakeup_admins from anon, authenticated;
create or replace function public.is_wakeup_admin()
returns boolean language sql stable security definer set search_path = ''
as $$ select exists (select 1 from public.wakeup_admins a where a.user_id = auth.uid()); $$;
revoke all on function public.is_wakeup_admin() from public;
grant execute on function public.is_wakeup_admin() to authenticated;
drop policy if exists "creatorAdmin can read search logs" on public.search_logs;
create policy "creatorAdmin can read search logs" on public.search_logs for select to authenticated using (public.is_wakeup_admin());
