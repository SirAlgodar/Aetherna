-- Aetherna Nexus — Closed Beta schema (Supabase)
-- Cole este arquivo inteiro no SQL Editor do Supabase e clique em Run.
-- Projeto: erlhymsxhfmkndstijcq

create extension if not exists pgcrypto;

-- Perfil do jogador (1 por conta)
create table if not exists public.profiles (
  id uuid primary key references auth.users (id) on delete cascade,
  username text not null unique
    check (char_length(username) between 3 and 20)
    check (username ~ '^[A-Za-z0-9_]+$'),
  created_at timestamptz not null default now()
);

-- Registro individual de partidas
create table if not exists public.matches (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles (id) on delete cascade,
  hero text not null,
  result text not null check (result in ('victory', 'defeat')),
  duration_sec integer not null check (duration_sec >= 0),
  kills integer not null default 0 check (kills >= 0),
  deaths integer not null default 0 check (deaths >= 0),
  assists integer not null default 0 check (assists >= 0),
  damage_dealt integer not null default 0 check (damage_dealt >= 0),
  damage_taken integer not null default 0 check (damage_taken >= 0),
  healing_done integer not null default 0 check (healing_done >= 0),
  level integer not null default 1 check (level between 1 and 20),
  lane text check (lane in ('top', 'mid', 'bot', 'jungle')),
  talents jsonb not null default '[]'::jsonb,
  game_version text not null default 'beta-0.1',
  created_at timestamptz not null default now()
);

create index if not exists matches_user_created_idx
  on public.matches (user_id, created_at desc);

-- Seguranca: cada jogador so ve/edita os proprios dados
alter table public.profiles enable row level security;
alter table public.matches enable row level security;

drop policy if exists "profiles_select_own" on public.profiles;
create policy "profiles_select_own"
  on public.profiles for select
  using (auth.uid() = id);

drop policy if exists "profiles_insert_own" on public.profiles;
create policy "profiles_insert_own"
  on public.profiles for insert
  with check (auth.uid() = id);

drop policy if exists "profiles_update_own" on public.profiles;
create policy "profiles_update_own"
  on public.profiles for update
  using (auth.uid() = id)
  with check (auth.uid() = id);

drop policy if exists "matches_select_own" on public.matches;
create policy "matches_select_own"
  on public.matches for select
  using (auth.uid() = user_id);

drop policy if exists "matches_insert_own" on public.matches;
create policy "matches_insert_own"
  on public.matches for insert
  with check (auth.uid() = user_id);
