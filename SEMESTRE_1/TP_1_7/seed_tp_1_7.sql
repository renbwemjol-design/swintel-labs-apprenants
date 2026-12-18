DROP TABLE IF EXISTS public."AuditRenduEcran" CASCADE;
DROP TABLE IF EXISTS public."ProfilsTerminauxFlotte" CASCADE;

CREATE TABLE public."ProfilsTerminauxFlotte" (
  id int primary key, modele text not null, largeur_dp numeric not null,
  hauteur_dp numeric not null, text_scale numeric not null, orientation text not null
);

CREATE TABLE public."AuditRenduEcran" (
  id uuid not null default gen_random_uuid() primary key,
  created_at timestamp with time zone not null default now(),
  modele text not null, mode_rendu text not null, hauteur_carte_dp numeric not null, overflow_detecte boolean not null
);

GRANT ALL ON public."ProfilsTerminauxFlotte", public."AuditRenduEcran" TO anon, authenticated;
INSERT INTO public."ProfilsTerminauxFlotte" (id, modele, largeur_dp, hauteur_dp, text_scale, orientation) VALUES
  (1, 'TECNO_SPARK_9_YABASSI', 320, 480, 1.8, 'PORTRAIT'),
  (2, 'SAMSUNG_GALAXY_A17', 412, 830, 1.0, 'PORTRAIT'),
  (3, 'TECNO_PAYSAGE_COMPTOIR', 640, 320, 1.4, 'PAYSAGE');
