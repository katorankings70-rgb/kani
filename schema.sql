-- KVCC online database. Paste this whole file into Supabase > SQL Editor > Run.
create table if not exists kvcc_state(id int primary key, data jsonb not null default '{}', updated_at timestamptz default now());
create table if not exists kvcc_inbox(id bigserial primary key, kind text not null, data jsonb not null, created_at timestamptz default now());
alter table kvcc_state enable row level security;
alter table kvcc_inbox enable row level security;
-- id 1 = public website content (anyone can read). id 2 = private data (members, giving...) only signed-in admins.
create policy "public site read" on kvcc_state for select to anon using (id = 1);
create policy "admin all state" on kvcc_state for all to authenticated using (true) with check (true);
-- visitors can only ADD forms (members, prayer, testimony, check-in...). Only admins can read or delete them.
create policy "anyone can submit" on kvcc_inbox for insert to anon, authenticated with check (true);
create policy "admin read inbox" on kvcc_inbox for select to authenticated using (true);
create policy "admin clear inbox" on kvcc_inbox for delete to authenticated using (true);
-- file storage for MP3s
insert into storage.buckets(id,name,public) values('kvcc','kvcc',true) on conflict do nothing;
create policy "files public read" on storage.objects for select using (bucket_id='kvcc');
create policy "files admin add" on storage.objects for insert to authenticated with check (bucket_id='kvcc');
create policy "files admin update" on storage.objects for update to authenticated using (bucket_id='kvcc');
create policy "files admin delete" on storage.objects for delete to authenticated using (bucket_id='kvcc');
