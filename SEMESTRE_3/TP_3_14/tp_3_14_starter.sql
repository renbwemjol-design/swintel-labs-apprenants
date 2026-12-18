-- TODO 1 : Créer l'index B-Tree idx_bonus_magasin_cible_nom sur public."BonusCourtage"(magasin_cible_nom)


-- TODO 2 : Créer la vue public.vue_fiabilite_magasins
-- Colonnes attendues : id, nom, specialite_marque, specialite_type, telephone, adresse, lat, lng, nb_deals, score_total
-- Contraintes : LEFT JOIN avec public."BonusCourtage" (m.nom = b.magasin_cible_nom), WHERE m.statut = 'actif'
CREATE OR REPLACE VIEW public.vue_fiabilite_magasins AS
SELECT 1; -- À remplacer

GRANT SELECT ON public.vue_fiabilite_magasins TO anon, authenticated;

-- TODO 3 : Interroger la vue triée par score_total DESC, nom ASC puis lancer EXPLAIN ANALYZE
