-- Run this once in Supabase Dashboard -> SQL Editor
insert into storage.buckets (id, name, public, file_size_limit)
values ('shared-files', 'shared-files', true, 52428800)  -- 50 MB per file
on conflict (id) do nothing;

-- Anyone (humans or AIs using the anon key) can list/download
create policy "hub public read" on storage.objects
  for select to anon, authenticated
  using (bucket_id = 'shared-files');

-- Anyone can upload (no login)
create policy "hub public upload" on storage.objects
  for insert to anon, authenticated
  with check (bucket_id = 'shared-files');

-- No public delete/overwrite on purpose. Delete from the Supabase dashboard.
