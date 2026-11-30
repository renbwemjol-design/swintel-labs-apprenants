DROP TABLE IF EXISTS public."AuditSouteStorage" CASCADE;
DROP TABLE IF EXISTS public."FluxBinairesEntrants" CASCADE;

CREATE TABLE public."FluxBinairesEntrants" (
  id int primary key, nom_fichier text not null, mime_declare text not null,
  taille_octets bigint not null, magic_header text not null
);

CREATE TABLE public."AuditSouteStorage" (
  id uuid not null default gen_random_uuid() primary key,
  created_at timestamp with time zone not null default now(),
  nom_fichier text not null, statut_ingestion text not null, motif_rejet text null
);

GRANT ALL ON public."FluxBinairesEntrants", public."AuditSouteStorage" TO anon, authenticated;
INSERT INTO public."FluxBinairesEntrants" (id, nom_fichier, mime_declare, taille_octets, magic_header) VALUES
  (1, 'alerte_yabassi_01.m4a', 'audio/m4a', 184320, '0000002066747970'),
  (2, 'video_lourde_douala.m4a', 'audio/m4a', 6291456, '0000002066747970'),
  (3, 'photo_facade_garage.jpg', 'image/jpeg', 450000, 'FFD8FFE000104A46'),
  (4, 'cheval_troie_deguise.m4a', 'audio/m4a', 95000, '4D5A900003000000');
