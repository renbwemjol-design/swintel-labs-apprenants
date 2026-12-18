DROP TABLE IF EXISTS public."AuditBenchmarkReseau" CASCADE;
DROP TABLE IF EXISTS public."AlertesBench" CASCADE;

CREATE TABLE public."AlertesBench" (
  id uuid not null default gen_random_uuid() primary key, created_at timestamptz not null default now(),
  demandeur_id text not null, type_flux text not null, audio_url text not null,
  statut_alerte text not null, marque_concernee text not null, piece_concernee text not null, notes_terrain text not null
);

CREATE TABLE public."AuditBenchmarkReseau" (
  id uuid not null default gen_random_uuid() primary key, created_at timestamptz not null default now(),
  octets_bruts int not null, octets_chirurgicaux int not null, reduction_pourcent numeric not null, statut_decouvert text not null
);

GRANT ALL ON public."AlertesBench", public."AuditBenchmarkReseau" TO anon, authenticated;
INSERT INTO public."AlertesBench" (created_at, demandeur_id, type_flux, audio_url, statut_alerte, marque_concernee, piece_concernee, notes_terrain)
SELECT now() + (g || ' seconds')::interval, '237699000001', 'presentiel', 'https://swintel.cm' || g || '.m4a',
  CASE WHEN g = 10 THEN 'reponse_ORNY_AUTO' ELSE 'en_attente' END,
  'Toyota Hilux', 'Amortisseur Avant Renforce', repeat('Diagnostic acoustique terrain Camp Yabassi Douala - ', 4)
FROM generate_series(1, 10) AS g;
