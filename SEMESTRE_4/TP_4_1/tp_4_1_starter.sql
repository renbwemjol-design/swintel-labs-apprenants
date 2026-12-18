-- TODO 1 : Ajouter la colonne geog geography(Point, 4326) sur public."Magasins",
-- la peupler avec ST_SetSRID(ST_MakePoint(lng, lat), 4326)::geography et créer l'index GIST idx_magasins_geog_gist

-- TODO 2 : Créer la fonction RPC STABLE public.filtrer_magasins_rayon_5km(lat_g1 float, lng_g1 float, rayon_m float default 5000.0)
-- Colonnes retournées : id bigint, nom text, specialite_marque text, distance_metres float
-- Contraintes : statut = 'actif' et ST_DWithin(m.geog, ST_SetSRID(ST_MakePoint(lng_g1, lat_g1), 4326)::geography, rayon_m)

GRANT EXECUTE ON FUNCTION public.filtrer_magasins_rayon_5km(double precision, double precision, double precision) TO anon, authenticated;

-- TODO 3 : Tester depuis Camp Yabassi (4.0511, 9.7085), vérifier EXPLAIN ANALYZE (< 5 ms)
-- et insérer le résultat dans public."AuditSpatialSwintel"
