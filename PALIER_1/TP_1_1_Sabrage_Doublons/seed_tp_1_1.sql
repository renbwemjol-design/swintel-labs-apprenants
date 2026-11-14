-- ============================================================================
-- JEU DE DONNÉES DE TEST : SIMULATION DU GOUDRON DE CAMP YABASSI
-- ============================================================================

INSERT INTO public."Alertes" (id, created_at, demandeur_id, type_flux, statut_alerte, marque_concernee, piece_concernee) VALUES
-- CAS 1 : Rafale d'Ornella (699112233) - 3 clics en 50 secondes sur un Amortisseur Toyota
-- Résultat attendu : Seule la ligne de 10:00:00 doit survivre. Les deux autres doivent être purgées.
('11111111-1111-1111-1111-111111111101', '2026-11-13 10:00:00+01', '237699112233', 'presentiel', 'en_attente', 'Toyota', 'Amortisseur'),
('11111111-1111-1111-1111-111111111102', '2026-11-13 10:00:25+01', '237699112233', 'presentiel', 'en_attente', 'Toyota', 'Amortisseur'),
('11111111-1111-1111-1111-111111111103', '2026-11-13 10:00:50+01', '237699112233', 'presentiel', 'en_attente', 'Toyota', 'Amortisseur'),

-- CAS 2 : Clic légitime d'Ornella plus tard (écart de 2 min 05 sec avec le dernier clic, ou 2 min 55 sec avec le premier)
-- Résultat attendu : DOIT SURVIVRE (écart > 2 minutes).
('11111111-1111-1111-1111-111111111104', '2026-11-13 10:02:55+01', '237699112233', 'presentiel', 'en_attente', 'Toyota', 'Amortisseur'),

-- CAS 3 : Concurrence légitime - Daddy (677445566) cherche exactement la même pièce 10 secondes après Ornella
-- Résultat attendu : DOIT SURVIVRE (demandeur_id différent).
('22222222-2222-2222-2222-222222222201', '2026-11-13 10:00:10+01', '237677445566', 'distanciel', 'en_attente', 'Toyota', 'Amortisseur'),

-- CAS 4 : Double clic de Daddy sur un Cardan Mercedes à 1 min 59 sec d'intervalle (Limite critique)
-- Résultat attendu : La ligne de 11:16:59 doit être purgée.
('22222222-2222-2222-2222-222222222202', '2026-11-13 11:15:00+01', '237677445566', 'distanciel', 'en_attente', 'Mercedes', 'Cardan'),
('22222222-2222-2222-2222-222222222203', '2026-11-13 11:16:59+01', '237677445566', 'distanciel', 'en_attente', 'Mercedes', 'Cardan'),

-- CAS 5 : Recherche différente de Daddy dans la même minute (Crémaillère Mercedes)
-- Résultat attendu : DOIT SURVIVRE (piece_concernee différente).
('22222222-2222-2222-2222-222222222204', '2026-11-13 11:15:30+01', '237677445566', 'distanciel', 'en_attente', 'Mercedes', 'Crémaillère');
