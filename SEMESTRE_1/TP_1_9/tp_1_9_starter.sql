-- SQUELETTE DE DÉPART TP 1.9 (À COMPLÉTER PAR L'APPRENANT)

-- TODO 1 : Configurez REPLICA IDENTITY FULL sur "Alertes" et "ReponsesAlertes"
-- et ajoutez-les à la publication temps réel supabase_realtime.


-- TODO 2 : Créez la fonction déclencheur public.on_reponse_specialiste()
-- (passe statut_alerte à 'repondue' dans "Alertes" et insère une trace 'OFFRE_RECUE' dans "JournalFlux")


-- TODO 3 : Attachez le trigger trg_on_reponse_specialiste (AFTER INSERT ON "ReponsesAlertes")

