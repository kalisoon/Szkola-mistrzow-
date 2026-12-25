-- Szkoła mistrzów: ranking kobiet i mężczyzn (udział dobrowolny, pod pseudonimem).
-- Wklej całość w Supabase → SQL Editor → New query → Run.
create table if not exists public.ranking (
  user_id uuid primary key default auth.uid() references auth.users(id) on delete cascade,
  nick text not null check (char_length(nick) between 3 and 20),
  grp text not null check (grp in ('k','m')),
  month text not null check (month ~ '^\d{4}-\d{2}$'),
  month_pts int not null default 0 check (month_pts between 0 and 1000),
  month_days int not null default 0 check (month_days between 0 and 31),
  total_pts int not null default 0 check (total_pts between 0 and 200000),
  updated_at timestamptz not null default now()
);
alter table public.ranking add column if not exists grp text not null default 'm' check (grp in ('k','m'));
create unique index if not exists ranking_nick_unique on public.ranking (lower(nick));
alter table public.ranking enable row level security;
revoke all on public.ranking from anon;
grant select, insert, update, delete on public.ranking to authenticated;
drop policy if exists "ranking: odczyt dla zalogowanych" on public.ranking;
drop policy if exists "ranking: własny wpis" on public.ranking;
drop policy if exists "ranking: zmiana własnego" on public.ranking;
drop policy if exists "ranking: usunięcie własnego" on public.ranking;
create policy "ranking: odczyt dla zalogowanych" on public.ranking for select to authenticated using (true);
create policy "ranking: własny wpis" on public.ranking for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "ranking: zmiana własnego" on public.ranking for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
create policy "ranking: usunięcie własnego" on public.ranking for delete to authenticated using ((select auth.uid()) = user_id);
