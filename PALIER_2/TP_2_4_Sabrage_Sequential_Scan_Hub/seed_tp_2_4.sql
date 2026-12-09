DROP TABLE IF EXISTS public."AlertesHub_Test" CASCADE;

CREATE TABLE public."AlertesHub_Test" (
  id uuid not null default gen_random_uuid() primary key,
  created_at timestamptz not null default now(),
  demandeur_id text not null,
  statut_alerte text not null,
  marque_concernee text not null,
  piece_concernee text not null
);

INSERT INTO public."AlertesHub_Test" (created_at, demandeur_id, statut_alerte, marque_concernee, piece_concernee)
SELECT
  now() - (g || ' seconds')::interval,
  '237699' || lpad((g % 10000)::text, 6, '0'),
  CASE WHEN g % 5 = 0 THEN 'en_attente' ELSE 'reponse_ORNY_AUTO' END,
  CASE WHEN g % 2 = 0 THEN 'Toyota' ELSE 'Mercedes' END,
  CASE WHEN g % 3 = 0 THEN 'Amortisseur' ELSE 'Crémaillère' END
FROM generate_series(1, 100000) AS g;
