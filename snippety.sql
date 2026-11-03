-- Komendy i snippety: tabela i RLS
-- Wklej w Supabase: SQL Editor -> New query -> Run

create table if not exists public.snippety (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  tytul text not null check (char_length(tytul) between 1 and 200),
  jezyk text not null default 'powershell' check (jezyk in ('powershell', 'cmd', 'bash', 'sql', 'inne')),
  tresc text not null,
  opis text not null default '',
  tagi text not null default '',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists snippety_user_idx on public.snippety (user_id, created_at desc);

alter table public.snippety enable row level security;

drop policy if exists "own snippety" on public.snippety;
create policy "own snippety" on public.snippety
  for all using (user_id = auth.uid()) with check (user_id = auth.uid());
