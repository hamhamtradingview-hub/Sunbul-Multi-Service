-- Run once in Supabase: SQL Editor -> New query -> replace hamhamtradingview@gmail.com (3 places below are the same email, lowercase) -> Run.
-- 1) Messages from the contact form
create table if not exists messages (
  id bigint generated always as identity primary key,
  name text, phone text, email text, interest text,
  message text check (char_length(message) <= 2000),
  read boolean default false,
  created_at timestamptz default now()
);
alter table messages enable row level security;
drop policy if exists "anyone can send" on messages;
drop policy if exists "admin read" on messages;
drop policy if exists "admin update" on messages;
drop policy if exists "admin delete" on messages;
create policy "anyone can send" on messages for insert to anon, authenticated with check (true);
create policy "admin read" on messages for select using (auth.jwt() ->> 'email' = 'hamhamtradingview@gmail.com');
create policy "admin update" on messages for update using (auth.jwt() ->> 'email' = 'hamhamtradingview@gmail.com') with check (auth.jwt() ->> 'email' = 'hamhamtradingview@gmail.com');
create policy "admin delete" on messages for delete using (auth.jwt() ->> 'email' = 'hamhamtradingview@gmail.com');

-- 2) Website content (contact details, about, team, testimonials)
create table if not exists settings (key text primary key, value jsonb not null default '{}'::jsonb);
alter table settings enable row level security;
drop policy if exists "site read" on settings;
drop policy if exists "site write" on settings;
create policy "site read" on settings for select using (true);
create policy "site write" on settings for all using (auth.jwt() ->> 'email' = 'hamhamtradingview@gmail.com') with check (auth.jwt() ->> 'email' = 'hamhamtradingview@gmail.com');
