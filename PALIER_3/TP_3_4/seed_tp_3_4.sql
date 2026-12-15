DROP TABLE IF EXISTS public."AuditPerceptronSwintel" CASCADE;
DROP TABLE IF EXISTS public."DatasetUrgencesYabassi" CASCADE;

CREATE TABLE public."DatasetUrgencesYabassi" (
  id int primary key,
  x1_immobilisation numeric not null,
  x2_securite_freinage numeric not null,
  x3_demande_prix numeric not null,
  x4_hors_sujet numeric not null,
  classe_cible int not null,
  libelle_classe text not null
);

CREATE TABLE public."AuditPerceptronSwintel" (
  id uuid not null default gen_random_uuid() primary key,
  created_at timestamptz not null default now(),
  erreur_gradient_max numeric not null,
  perte_finale numeric not null,
  precision_validation numeric not null,
  duree_ms numeric not null
);

GRANT ALL ON public."DatasetUrgencesYabassi", public."AuditPerceptronSwintel" TO anon, authenticated;

INSERT INTO public."DatasetUrgencesYabassi" VALUES
  (1, 0.95, 0.90, 0.05, 0.00, 0, 'PANNE_IMMOBILISANTE'),
  (2, 0.90, 0.85, 0.10, 0.00, 0, 'PANNE_IMMOBILISANTE'),
  (3, 0.10, 0.15, 0.95, 0.00, 1, 'DEVIS_COMPARATIF'),
  (4, 0.05, 0.10, 0.90, 0.05, 1, 'DEVIS_COMPARATIF'),
  (5, 0.10, 0.05, 0.20, 0.05, 2, 'CARROSSERIE'),
  (6, 0.05, 0.05, 0.15, 0.05, 2, 'CARROSSERIE'),
  (7, 0.00, 0.00, 0.05, 0.95, 3, 'BRUIT_HORS_SUJET'),
  (8, 0.05, 0.00, 0.00, 0.90, 3, 'BRUIT_HORS_SUJET');
