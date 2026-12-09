DROP TABLE IF EXISTS public."BonusMP2_Test", public."AlertesMP2_Test" CASCADE;

CREATE TABLE public."AlertesMP2_Test" (
  id uuid not null default gen_random_uuid() primary key,
  created_at timestamptz not null default now(),
  cloturee_at timestamptz,
  demandeur_id text not null,
  type_flux text not null,
  statut_alerte text not null,
  resultat_deal text,
  montant_exact numeric
);

CREATE TABLE public."BonusMP2_Test" (
  id bigint generated always as identity primary key,
  courtier_id text not null,
  magasin_cible_nom text not null,
  points_gagnes int not null
);

INSERT INTO public."AlertesMP2_Test" (created_at, cloturee_at, demandeur_id, type_flux, statut_alerte, resultat_deal, montant_exact)
SELECT
  now() - (g || ' minutes')::interval,
  CASE WHEN g % 5 = 0 THEN NULL ELSE now() - ((g - 3) || ' minutes')::interval END,
  '237699' || lpad((g % 500)::text, 6, '0'),
  CASE WHEN g % 2 = 0 THEN 'COMPTOIR' ELSE 'TELEPHONE' END,
  CASE WHEN g % 5 = 0 THEN 'en_attente' ELSE 'reponse_ORNY_AUTO' END,
  CASE WHEN g % 5 = 0 THEN NULL WHEN g % 2 = 0 THEN 'gagne' ELSE 'perdu' END,
  CASE WHEN g % 5 = 0 THEN NULL ELSE (20000 + (g % 80) * 1000)::numeric END
FROM generate_series(1, 100000) AS g;

INSERT INTO public."BonusMP2_Test" (courtier_id, magasin_cible_nom, points_gagnes)
SELECT '237677' || lpad((g % 35)::text, 6, '0'), 'BOUTIQUE #' || (g % 35), CASE WHEN g % 4 = 0 THEN -5 ELSE 10 END
FROM generate_series(1, 2000) AS g;
