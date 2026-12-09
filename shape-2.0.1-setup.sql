-- SHAPE 2.0.1 — criar armazenamento dos módulos editáveis
-- Execute este script no Supabase > SQL Editor > New query > Run.
create table if not exists public.shape_records (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  module text not null check (module in ('food','training','evolution')),
  title text not null,
  payload jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
alter table public.shape_records enable row level security;
drop policy if exists "Users read own shape records" on public.shape_records;
create policy "Users read own shape records" on public.shape_records
for select to authenticated using (auth.uid() = user_id);
drop policy if exists "Users insert own shape records" on public.shape_records;
create policy "Users insert own shape records" on public.shape_records
for insert to authenticated with check (auth.uid() = user_id);
drop policy if exists "Users update own shape records" on public.shape_records;
create policy "Users update own shape records" on public.shape_records
for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
drop policy if exists "Users delete own shape records" on public.shape_records;
create policy "Users delete own shape records" on public.shape_records
for delete to authenticated using (auth.uid() = user_id);
grant select, insert, update, delete on public.shape_records to authenticated;

-- Campos adicionais para identidade visual editável por conta
alter table public.preferences add column if not exists app_title text default 'SHAPE';
alter table public.preferences add column if not exists logo_text text default 'S';
