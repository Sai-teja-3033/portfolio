-- Run this ONCE in Supabase: SQL Editor > New query > paste > Run.
-- FIRST change YOUR_EMAIL@example.com below to the email you will log in to /admin.html with.

create or replace function public.is_owner() returns boolean
language sql stable as $$ select (auth.jwt()->>'email') = 'vishnusaitejakonda@gmail.com' $$;

create table if not exists public.portfolio (id int primary key, data jsonb not null default '{}'::jsonb);
insert into public.portfolio (id, data) values (1,
 '{"site":{"name":"Your Name","tag":"Videographer · Editor · Instant reel maker","about":"","email":"","phone":"","ig":"","hero":"","heroM":""},"works":[]}')
on conflict (id) do nothing;

alter table public.portfolio enable row level security;
create policy "public read" on public.portfolio for select using (true);
create policy "owner write" on public.portfolio for all to authenticated
  using (public.is_owner()) with check (public.is_owner());

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('media','media',true,52428800,array['image/*','video/*'])
on conflict (id) do update set public = true, file_size_limit = 52428800, allowed_mime_types = array['image/*','video/*'];

create policy "media read" on storage.objects for select using (bucket_id = 'media');
create policy "media owner insert" on storage.objects for insert to authenticated with check (bucket_id = 'media' and public.is_owner());
create policy "media owner update" on storage.objects for update to authenticated using (bucket_id = 'media' and public.is_owner());
create policy "media owner delete" on storage.objects for delete to authenticated using (bucket_id = 'media' and public.is_owner());
