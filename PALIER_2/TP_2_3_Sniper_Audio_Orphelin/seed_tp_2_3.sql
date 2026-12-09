DROP TABLE IF EXISTS public."AuditLiberationFluxAudio" CASCADE;
DROP TABLE IF EXISTS public."FluxAudioAlertes" CASCADE;

CREATE TABLE public."FluxAudioAlertes" (
  id int primary key, boutique text not null, taille_ko int not null,
  duree_telechargement_ms int not null, delai_fermeture_ecran_ms int
);

CREATE TABLE public."AuditLiberationFluxAudio" (
  id uuid not null default gen_random_uuid() primary key, created_at timestamptz not null default now(),
  boutique text not null, octets_telecharges int not null, ram_residuelle_octets int not null, statut_flux text not null
);

GRANT ALL ON public."FluxAudioAlertes", public."AuditLiberationFluxAudio" TO anon, authenticated;
INSERT INTO public."FluxAudioAlertes" (id, boutique, taille_ko, duree_telechargement_ms, delai_fermeture_ecran_ms) VALUES
  (1, 'ORNY AUTO YABASSI', 120, 400, null),
  (2, 'TOKO PIECES DOUALA', 2400, 3500, 300),
  (3, 'GARAGE AKWA NORD', 1800, 2800, 250);
