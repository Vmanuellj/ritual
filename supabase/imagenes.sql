-- ritual. · Imágenes (logo del negocio y fotos de productos)
-- Pega todo esto en Supabase → SQL Editor y dale Run. Se puede correr más de una vez.
-- Las imágenes se guardan en Supabase Storage, en una carpeta por cuenta.
-- Cualquiera con el link de una imagen la puede ver (así salen en tickets y PDFs),
-- pero solo el dueño de la cuenta puede subir, cambiar o borrar las suyas.

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('ritual-media', 'ritual-media', true, 2097152, array['image/jpeg','image/png','image/webp'])
on conflict (id) do update
  set public = true,
      file_size_limit = excluded.file_size_limit,
      allowed_mime_types = excluded.allowed_mime_types;

drop policy if exists "ritual media: subir lo propio"  on storage.objects;
drop policy if exists "ritual media: cambiar lo propio" on storage.objects;
drop policy if exists "ritual media: borrar lo propio" on storage.objects;

create policy "ritual media: subir lo propio" on storage.objects
  for insert to authenticated
  with check (bucket_id = 'ritual-media' and (storage.foldername(name))[1] = auth.uid()::text);

create policy "ritual media: cambiar lo propio" on storage.objects
  for update to authenticated
  using (bucket_id = 'ritual-media' and (storage.foldername(name))[1] = auth.uid()::text)
  with check (bucket_id = 'ritual-media' and (storage.foldername(name))[1] = auth.uid()::text);

create policy "ritual media: borrar lo propio" on storage.objects
  for delete to authenticated
  using (bucket_id = 'ritual-media' and (storage.foldername(name))[1] = auth.uid()::text);
