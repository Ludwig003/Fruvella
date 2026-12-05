-- Fruvella: player progress table
-- Run this once in Supabase → SQL Editor → New query → Run

create table if not exists public.progress (
  user_id    uuid primary key references auth.users on delete cascade,
  username   text,
  stars      int[] not null default '{}',
  updated_at timestamptz default now()
);

alter table public.progress enable row level security;

-- every player can read and change only their own row
create policy "read own progress"   on public.progress
  for select using ((select auth.uid()) = user_id);

create policy "insert own progress" on public.progress
  for insert with check ((select auth.uid()) = user_id);

create policy "update own progress" on public.progress
  for update using ((select auth.uid()) = user_id);
