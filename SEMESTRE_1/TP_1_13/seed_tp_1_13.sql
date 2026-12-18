DROP TABLE IF EXISTS public."AuditAcquisitionGps" CASCADE;
DROP TABLE IF EXISTS public."SondesGpsTerrain" CASCADE;

CREATE TABLE public."SondesGpsTerrain" (
  id int primary key, boutique text not null, lat_capteur double precision not null,
  lng_capteur double precision not null, latence_simulee_ms int not null
);

CREATE TABLE public."AuditAcquisitionGps" (
  id uuid not null default gen_random_uuid() primary key, created_at timestamptz not null default now(),
  boutique text not null, lat_finale double precision not null, lng_finale double precision not null, mode_resolution text not null
);

GRANT ALL ON public."SondesGpsTerrain", public."AuditAcquisitionGps" TO anon, authenticated;
INSERT INTO public."SondesGpsTerrain" (id, boutique, lat_capteur, lng_capteur, latence_simulee_ms) VALUES
  (1, 'GARAGE AKWA CENTRE', 4.0542, 9.7015, 450),
  (2, 'HANGAR TOLE YABASSI 01', 4.0600, 9.7800, 6500),
  (3, 'BOUTIQUE NEW BELL', 4.0389, 9.7180, 1200),
  (4, 'SOUS-SOL MARCHE CENTRAL', 4.0480, 9.7100, 8000);
