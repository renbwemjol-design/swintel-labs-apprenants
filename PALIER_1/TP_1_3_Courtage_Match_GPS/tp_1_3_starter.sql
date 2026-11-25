-- SQUELETTE DE DÉPART TP 1.3 (À COMPLÉTER PAR L'APPRENANT)

-- TODO 1 : Auditez la latence avant indexation avec EXPLAIN ANALYZE
-- sur public."Alertes" (statut_alerte = 'en_cours' ORDER BY created_at DESC LIMIT 20)


-- TODO 2 : Activez pg_trgm, créez l'index GIN sur public."Magasins"(specialite_marque)
-- et l'index composite B-Tree sur public."Alertes"(statut_alerte, created_at DESC)


-- TODO 3 : Créez la fonction SQL distance_km(lat1, lng1, lat2, lng2) (Haversine)
-- et écrivez la requête Courtage Match (spécialistes 'certifie' de 'Range Rover' <= 5 km de G1: 4.0511, 9.7085)

