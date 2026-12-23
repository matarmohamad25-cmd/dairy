-- أقسام خاصة: كل مستخدم بيشوف أقسامه بس
create table if not exists public.sections (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  name text not null,
  items jsonb not null default '[]'::jsonb,
  created_at timestamptz not null default now()
);
alter table public.sections enable row level security;
drop policy if exists "own sections" on public.sections;
create policy "own sections" on public.sections for all to authenticated
  using (auth.uid() = user_id) with check (auth.uid() = user_id);
grant select, insert, update, delete on public.sections to authenticated;
