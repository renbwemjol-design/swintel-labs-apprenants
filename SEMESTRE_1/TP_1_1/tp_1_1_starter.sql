-- SQUELETTE DE DÉPART TP 1.1 (À COMPLÉTER PAR L'APPRENANT)
BEGIN;

-- 1. Écrivez votre CTE avec ROW_NUMBER() OVER (PARTITION BY ... ORDER BY created_at ASC)
-- Indice : utilisez RIGHT(REGEXP_REPLACE(telephone, '[^0-9]', '', 'g'), 9)


-- 2. Supprimez les doublons dont le rang est strictement supérieur à 1


-- 3. Normalisez les numéros restants sur 9 chiffres


-- 4. Ajoutez la contrainte UNIQUE et la contrainte CHECK sur la colonne telephone


COMMIT;
