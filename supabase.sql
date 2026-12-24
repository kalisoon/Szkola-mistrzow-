-- Trening mistrzów: tabela na dane użytkowników.
-- Wklej całość w Supabase → SQL Editor → New query → Run.
create table if not exists public.items (
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  id text not null,
  data jsonb not null,
  updated_at timestamptz not null default now(),
  primary key (user_id, id)
);
alter table public.items enable row level security;
revoke all on public.items from anon;
grant select, insert, update, delete on public.items to authenticated;
drop policy if exists "własne dane: odczyt" on public.items;
drop policy if exists "własne dane: dodawanie" on public.items;
drop policy if exists "własne dane: zmiana" on public.items;
drop policy if exists "własne dane: usuwanie" on public.items;
create policy "własne dane: odczyt" on public.items for select to authenticated using ((select auth.uid()) = user_id);
create policy "własne dane: dodawanie" on public.items for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "własne dane: zmiana" on public.items for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
create policy "własne dane: usuwanie" on public.items for delete to authenticated using ((select auth.uid()) = user_id);
