-- TODO 1 : Exécuter EXPLAIN (ANALYZE, BUFFERS) AVANT indexation sur les 20 dernières alertes
EXPLAIN (ANALYZE, BUFFERS)
SELECT id, created_at, demandeur_id, statut_alerte, marque_concernee, piece_concernee
FROM public."AlertesHub_Test"
ORDER BY created_at DESC LIMIT 20;

-- TODO 2 : Créer l'index B-Tree descendant idx_alertes_created_at_desc et lancer ANALYZE
-- CREATE INDEX ...;
-- ANALYZE ...;

-- TODO 3 : Relancer EXPLAIN (ANALYZE, BUFFERS) APRÈS indexation (< 5 ms)
-- EXPLAIN (ANALYZE, BUFFERS) ...;
