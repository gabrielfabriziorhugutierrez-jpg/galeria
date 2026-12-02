-- Ejecuta este script en Supabase > SQL Editor

-- Tabla de imágenes
create table if not exists public.images (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  user_email text,
  title text,
  path text not null,
  created_at timestamptz not null default now()
);

alter table public.images enable row level security;

create policy "Lectura pública" on public.images
  for select using (true);
create policy "Usuarios suben las suyas" on public.images
  for insert to authenticated with check (auth.uid() = user_id);
create policy "Usuarios borran las suyas" on public.images
  for delete to authenticated using (auth.uid() = user_id);

-- Bucket público de Storage
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('images', 'images', true, 5242880, array['image/jpeg','image/png','image/webp','image/gif'])
on conflict (id) do nothing;

create policy "Subir en su carpeta" on storage.objects
  for insert to authenticated
  with check (bucket_id = 'images' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "Borrar en su carpeta" on storage.objects
  for delete to authenticated
  using (bucket_id = 'images' and (storage.foldername(name))[1] = auth.uid()::text);
