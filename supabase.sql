-- Grana Leve: cole no Supabase > SQL Editor e toque em Run
create table if not exists public.items (
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  id text not null,
  data jsonb not null,
  updated_at timestamptz not null default now(),
  primary key (user_id, id)
);
alter table public.items enable row level security;
drop policy if exists "dono le" on public.items;
drop policy if exists "dono grava" on public.items;
drop policy if exists "dono altera" on public.items;
drop policy if exists "dono apaga" on public.items;
create policy "dono le" on public.items for select using (auth.uid() = user_id);
create policy "dono grava" on public.items for insert with check (auth.uid() = user_id);
create policy "dono altera" on public.items for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "dono apaga" on public.items for delete using (auth.uid() = user_id);
