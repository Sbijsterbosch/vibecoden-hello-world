-- Gastenboek-tabel voor Supabase (PostgreSQL)
-- Maakt de tabel aan en zet toegangsregels (RLS) zodat iedereen
-- berichten mag lezen en plaatsen — passend voor een openbaar gastenboek.

create table if not exists public.messages (
  id         bigint generated always as identity primary key,
  name       text not null check (char_length(name) between 1 and 60),
  message    text not null check (char_length(message) between 1 and 500),
  created_at timestamptz not null default now()
);

-- Row Level Security aanzetten
alter table public.messages enable row level security;

-- Iedereen (de publieke "anon"-sleutel) mag berichten lezen
drop policy if exists "Gastenboek lezen" on public.messages;
create policy "Gastenboek lezen"
  on public.messages
  for select
  to anon
  using (true);

-- Iedereen mag een nieuw bericht plaatsen
drop policy if exists "Gastenboek plaatsen" on public.messages;
create policy "Gastenboek plaatsen"
  on public.messages
  for insert
  to anon
  with check (true);
