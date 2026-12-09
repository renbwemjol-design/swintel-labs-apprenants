-- TODO 1 : Créer l'index partiel sur les alertes en attente et l'index couvrant BI
-- CREATE INDEX idx_mp2_alertes_attente ON public."AlertesMP2_Test" (created_at DESC) WHERE statut_alerte = 'en_attente';
-- CREATE INDEX idx_mp2_bi_ca ON public."AlertesMP2_Test" (resultat_deal) INCLUDE (type_flux, montant_exact);

-- TODO 2 : Créer les 3 vues SQL décisionnelles :
-- 1) public.v_mp2_ca_flux (type_flux, nb_deals, ca_fcfa)
-- 2) public.v_mp2_performance_courtiers (courtier_id, nb_actions, score_total)
-- 3) public.v_mp2_delai_cloture (statut_alerte, volume, delai_moyen_sec)

-- TODO 3 : Exécuter EXPLAIN (ANALYZE, BUFFERS) sur public.v_mp2_ca_flux (< 30 ms)
-- EXPLAIN (ANALYZE, BUFFERS) SELECT * FROM public.v_mp2_ca_flux;
