-- TODO 1 : Créer l'index couvrant idx_alertes_bi_gerant sur (demandeur_id, resultat_deal) INCLUDE (type_flux, montant_exact)
-- CREATE INDEX ...;

-- TODO 2 : Écrire la requête d'agrégation BI ventilée par type_flux pour demandeur_id = '237699000001' et resultat_deal = 'gagne'
-- SELECT ...;

-- TODO 3 : Exécuter EXPLAIN (ANALYZE, BUFFERS) sur la requête du TODO 2 pour prouver un Execution Time < 20 ms
-- EXPLAIN (ANALYZE, BUFFERS) ...;
