-- TODO 1 : Créer l'index HNSW idx_catalogue_hnsw_cosinus sur public."CatalogueVectorielSwintel"(embedding vector_cosine_ops)
-- Paramètres exigés : WITH (m = 16, ef_construction = 64)

-- TODO 2 : Créer la fonction RPC public.rechercher_pieces_semantiques(query_embedding vector(8), seuil_min float default 0.70)
-- Colonnes retournées : reference_oem text, designation_officielle text, marque text, prix_moyen_fcfa int, similarite float
-- Formule : 1 - (c.embedding <=> query_embedding) >= seuil_min, triée par similarite DESC LIMIT 3

GRANT EXECUTE ON FUNCTION public.rechercher_pieces_semantiques(vector, float) TO anon, authenticated;

-- TODO 3 : Tester la recherche sur le vecteur symptôme refroidissement moteur : '[0.04,0.04,0.05,0.05,0.71,0.69,0.05,0.05]'
-- Mesurer avec EXPLAIN ANALYZE (< 15 ms) et insérer le résultat dans public."AuditRechercheSemantique"
