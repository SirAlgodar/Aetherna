create table if not exists public.bug_reports (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references auth.users(id) on delete set null,
  username text,
  category text not null check (category in ('Gameplay','Visual','Som','Controles','Conta/Login','Performance','Outro')),
  description text not null check (char_length(description) between 5 and 2000),
  hero text,
  game_version text,
  user_agent text,
  status text not null default 'novo' check (status in ('novo','em analise','corrigido','descartado')),
  created_at timestamptz not null default now()
);
alter table public.bug_reports enable row level security;
drop policy if exists "bug_reports_insert_own" on public.bug_reports;
create policy "bug_reports_insert_own" on public.bug_reports
  for insert to authenticated with check (user_id = auth.uid());
drop policy if exists "bug_reports_select_own" on public.bug_reports;
create policy "bug_reports_select_own" on public.bug_reports
  for select to authenticated using (user_id = auth.uid());
