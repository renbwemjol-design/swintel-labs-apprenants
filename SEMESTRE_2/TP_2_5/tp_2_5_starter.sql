-- TODO 1 : Mesurer le poids JSON total en octets de SELECT * sur les 35 magasins
SELECT octet_length(json_agg(t)::text) AS octets_avant_select_etoile
FROM (SELECT * FROM public."MagasinsAdmin_Test" ORDER BY nom ASC) t;

-- TODO 2 : Écrire la projection sélective des 9 colonnes affichées dans ecran_admin.dart
-- SELECT id, nom, ... FROM public."MagasinsAdmin_Test" ORDER BY nom ASC;

-- TODO 3 : Calculer octets_avant_select_etoile, octets_apres_projection et gain_pourcent (> 50 %)
-- WITH avant AS (...), apres AS (...) SELECT ...;
