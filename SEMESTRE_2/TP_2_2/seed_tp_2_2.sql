DROP TABLE IF EXISTS public."AlertesBI_Test" CASCADE;

CREATE TABLE public."AlertesBI_Test" (
  id uuid not null default gen_random_uuid() primary key,
  created_at timestamptz not null default now(),
  demandeur_id text not null,
  type_flux text not null,
  resultat_deal text not null,
  montant_exact numeric not null
);

INSERT INTO public."AlertesBI_Test" (demandeur_id, type_flux, resultat_deal, montant_exact)
SELECT
  CASE WHEN g % 10 = 0 THEN '237699000001' ELSE '237677' || lpad((g % 1000)::text, 6, '0') END,
  CASE WHEN g % 2 = 0 THEN 'presentiel' ELSE 'distanciel' END,
  CASE WHEN g % 3 = 0 THEN 'gagne' ELSE 'perdu' END,
  (15000 + (g % 85) * 1000)::numeric
FROM generate_series(1, 5000) AS g;
