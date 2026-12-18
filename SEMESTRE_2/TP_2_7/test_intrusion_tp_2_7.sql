-- BANC DE TEST D'INTRUSION IDOR (SIMULATION VENDEUR B = 22222222-2222-2222-2222-222222222222)
BEGIN;
SET LOCAL ROLE authenticated;
SELECT set_config('request.jwt.claim.sub', '22222222-2222-2222-2222-222222222222', true);
SELECT set_config('request.jwt.claims', '{"sub":"22222222-2222-2222-2222-222222222222","role":"authenticated"}', true);
SELECT * FROM public."BonusCourtage";
UPDATE public."Alertes" SET statut_alerte = 'cloturee' WHERE id = 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa1';
ROLLBACK;
