DROP TABLE IF EXISTS public."MagasinsAdmin_Test" CASCADE;

CREATE TABLE public."MagasinsAdmin_Test" (
  id bigint generated always as identity primary key, created_at timestamptz not null default now(),
  nom text not null, specialite_marque text not null, specialite_type text not null,
  telephone text not null, adresse text not null, lat double precision not null, lng double precision not null,
  image_url text not null, statut text not null, audio_url text not null,
  description_interne_lourde text not null
);

INSERT INTO public."MagasinsAdmin_Test" (nom, specialite_marque, specialite_type, telephone, adresse, lat, lng, image_url, statut, audio_url, description_interne_lourde)
SELECT
  'BOUTIQUE YABASSI #' || lpad(g::text, 2, '0'),
  CASE WHEN g % 2 = 0 THEN 'Toyota' ELSE 'Mercedes' END,
  CASE WHEN g % 3 = 0 THEN 'Amortisseur' ELSE 'Crémaillère' END,
  '2376991000' || lpad(g::text, 2, '0'),
  'Allée Centrale Camp Yabassi, Bloc ' || g || ', Douala Cameroun',
  4.0510 + (g * 0.0001), 9.7679 + (g * 0.0001),
  'https://supabase.co' || g || '_1777629369000.jpg',
  CASE WHEN g % 2 = 0 THEN 'certifie' ELSE 'actif' END,
  'https://supabase.co_' || g || '.m4a',
  repeat('ARCHIVE_AUDIT_STOCK_COMPLET_CAMP_YABASSI_DOUALA_2026_', 6)
FROM generate_series(1, 35) AS g;
