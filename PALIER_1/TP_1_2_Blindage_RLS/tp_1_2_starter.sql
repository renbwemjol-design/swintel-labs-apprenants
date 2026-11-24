-- SQUELETTE DE DÉPART TP 1.2 (À COMPLÉTER PAR L'APPRENANT)

-- TODO 1 : Activez le Row-Level Security (RLS) sur "Alertes" et "BonusCourtage"
-- et accordez SELECT, INSERT, UPDATE au rôle authenticated.


-- TODO 2 : Créez les politiques d'isolation stricte sur "BonusCourtage"
-- (SELECT et INSERT uniquement pour courtier_id = auth.uid()::text)


-- TODO 3 : Créez les politiques anti-IDOR sur "Alertes"
-- (SELECT : statut_alerte = 'en_cours' OU demandeur_id = auth.uid()::text)
-- (INSERT et UPDATE : uniquement demandeur_id = auth.uid()::text avec USING + WITH CHECK)


-- BANC DE TEST D'INTRUSION IDOR (SIMULATION VENDEUR B = 22222222-...)
BEGIN;
SET LOCAL ROLE authenticated;
SELECT set_config('request.jwt.claim.sub', '22222222-2222-2222-2222-222222222222', true);
SELECT set_config('request.jwt.claims', '{"sub":"22222222-2222-2222-2222-222222222222","role":"authenticated"}', true);
SELECT * FROM public."BonusCourtage"; -- Doit afficher 1 seule ligne
COMMIT;
