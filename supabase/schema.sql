-- Run in Supabase SQL Editor. Enable RLS before connecting the frontend.
create table if not exists public.scholarships (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  name text not null,
  country text,
  university text,
  type text,
  deadline date not null,
  start_date date,
  status text not null default 'Researching',
  funding text,
  amount text,
  url text,
  notes text,
  color text default 'lilac',
  tasks jsonb not null default '[]'::jsonb,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create table if not exists public.user_notes (
  user_id uuid primary key references auth.users(id) on delete cascade,
  content text not null default '',
  updated_at timestamptz not null default now()
);
alter table public.scholarships enable row level security;
alter table public.user_notes enable row level security;
create policy "Users manage their own scholarships" on public.scholarships
  for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "Users manage their own notes" on public.user_notes
  for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
