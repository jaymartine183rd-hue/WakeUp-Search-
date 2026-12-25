-- WakeUp search-history storage and admin-only read access.
-- Run in Supabase Dashboard -> SQL Editor.
create table if not exists public.search_logs (
  id bigint generated always as identity primary key,
  created_at timestamptz not null default now(),
  query text not null check (char_length(query) <= 500),
  consented boolean not null default false check (consented = true),
  source text not null default 'wakeup-web'
);
alter table public.search_logs enable row level security;

drop policy if exists "consented visitor search insert" on public.search_logs;
create policy "consented visitor search insert"
on public.search_logs for insert to anon, authenticated
with check (consented = true and char_length(query) between 1 and 500);

create table if not exists public.wakeup_admins (
  user_id uuid primary key references auth.users(id) on delete cascade,
  username text not null unique check (username = 'creatorAdmin')
);
alter table public.wakeup_admins enable row level security;
revoke all on public.wakeup_admins from anon, authenticated;

-- SECURITY DEFINER allows the policy to check the private allowlist without
-- granting dashboard users direct access to the allowlist table.
create or replace function public.is_wakeup_admin()
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (
    select 1 from public.wakeup_admins a where a.user_id = auth.uid()
  );
$$;
revoke all on function public.is_wakeup_admin() from public;
grant execute on function public.is_wakeup_admin() to authenticated;

drop policy if exists "creatorAdmin can read search logs" on public.search_logs;
create policy "creatorAdmin can read search logs"
on public.search_logs for select to authenticated
using (public.is_wakeup_admin());

grant insert on public.search_logs to anon, authenticated;
grant select on public.search_logs to authenticated;
