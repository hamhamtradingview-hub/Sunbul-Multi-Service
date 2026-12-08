-- Run once in Supabase: SQL Editor -> New query -> paste -> replace ADMIN_EMAIL -> Run.
alter table listings add column if not exists images text[] default '{}';

insert into storage.buckets (id, name, public) values ('photos','photos',true)
  on conflict (id) do nothing;

drop policy if exists "photos public read" on storage.objects;
drop policy if exists "photos admin insert" on storage.objects;
drop policy if exists "photos admin delete" on storage.objects;
create policy "photos public read" on storage.objects for select
  using (bucket_id = 'photos');
create policy "photos admin insert" on storage.objects for insert
  with check (bucket_id = 'photos' and auth.jwt() ->> 'email' = 'ADMIN_EMAIL');
create policy "photos admin delete" on storage.objects for delete
  using (bucket_id = 'photos' and auth.jwt() ->> 'email' = 'ADMIN_EMAIL');
