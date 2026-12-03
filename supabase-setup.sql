-- PISCATO — tables et stockage privés dans le projet Supabase existant de Finova
-- Ce script ne modifie aucune table, fonction ou règle de Finova.
-- À exécuter dans Supabase > SQL Editor, connecté au projet partagé.

create table if not exists public.piscato_spots (
  owner_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  id text not null,
  name text not null,
  lat double precision not null,
  lon double precision not null,
  station_code text,
  station_group text,
  extra jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  primary key (owner_id, id),
  constraint piscato_spots_lat_check check (lat between -90 and 90),
  constraint piscato_spots_lon_check check (lon between -180 and 180)
);

create table if not exists public.piscato_catches (
  owner_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  id text not null,
  data jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  primary key (owner_id, id)
);

create table if not exists public.piscato_settings (
  owner_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  setting_key text not null,
  setting_value jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now(),
  primary key (owner_id, setting_key)
);

alter table public.piscato_spots enable row level security;
alter table public.piscato_catches enable row level security;
alter table public.piscato_settings enable row level security;

-- Policies explicites : un utilisateur ne voit et ne modifie que ses lignes.
drop policy if exists "Piscato users manage own spots" on public.piscato_spots;
create policy "Piscato users manage own spots"
  on public.piscato_spots for all to authenticated
  using (owner_id = (select auth.uid()))
  with check (owner_id = (select auth.uid()));

drop policy if exists "Piscato users manage own catches" on public.piscato_catches;
create policy "Piscato users manage own catches"
  on public.piscato_catches for all to authenticated
  using (owner_id = (select auth.uid()))
  with check (owner_id = (select auth.uid()));

drop policy if exists "Piscato users manage own settings" on public.piscato_settings;
create policy "Piscato users manage own settings"
  on public.piscato_settings for all to authenticated
  using (owner_id = (select auth.uid()))
  with check (owner_id = (select auth.uid()));

grant select, insert, update, delete on public.piscato_spots to authenticated;
grant select, insert, update, delete on public.piscato_catches to authenticated;
grant select, insert, update, delete on public.piscato_settings to authenticated;

-- Bucket privé pour les photos de prises. Aucun accès public.
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('piscato-private', 'piscato-private', false, 10485760,
        array['image/jpeg','image/png','image/webp'])
on conflict (id) do update set
  public = false,
  file_size_limit = 10485760,
  allowed_mime_types = array['image/jpeg','image/png','image/webp'];

-- Les fichiers doivent être rangés dans un dossier portant l'UID du propriétaire.
drop policy if exists "Piscato users read own photos" on storage.objects;
create policy "Piscato users read own photos"
  on storage.objects for select to authenticated
  using (bucket_id = 'piscato-private' and (storage.foldername(name))[1] = (select auth.uid())::text);

drop policy if exists "Piscato users upload own photos" on storage.objects;
create policy "Piscato users upload own photos"
  on storage.objects for insert to authenticated
  with check (bucket_id = 'piscato-private' and (storage.foldername(name))[1] = (select auth.uid())::text);

drop policy if exists "Piscato users update own photos" on storage.objects;
create policy "Piscato users update own photos"
  on storage.objects for update to authenticated
  using (bucket_id = 'piscato-private' and (storage.foldername(name))[1] = (select auth.uid())::text)
  with check (bucket_id = 'piscato-private' and (storage.foldername(name))[1] = (select auth.uid())::text);

drop policy if exists "Piscato users delete own photos" on storage.objects;
create policy "Piscato users delete own photos"
  on storage.objects for delete to authenticated
  using (bucket_id = 'piscato-private' and (storage.foldername(name))[1] = (select auth.uid())::text);

-- Fin du script Piscato.
