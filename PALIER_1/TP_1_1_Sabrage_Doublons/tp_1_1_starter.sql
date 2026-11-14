-- ============================================================================
-- SWINTEL AUTOMOTIVE NETWORK - LAB TP 1.1 : LE SABRAGE DES DOUBLONS TEMPORELS
-- ============================================================================

-- 1. CRÉATION DE LA TABLE DE SOUTE (Fournie)
DROP TABLE IF EXISTS public."Alertes" CASCADE;

CREATE TABLE public."Alertes" (
  id uuid NOT NULL DEFAULT gen_random_uuid(),
  created_at timestamp with time zone NOT NULL DEFAULT timezone('utc'::text, now()),
  demandeur_id text NOT NULL,
  type_flux text NOT NULL,
  audio_url text NULL,
  statut_alerte text NOT NULL DEFAULT 'en_cours'::text,
  marque_concernee text NULL,
  piece_concernee text NULL,
  CONSTRAINT "Alertes_pkey" PRIMARY KEY (id)
);

-- ============================================================================
-- TODO 1 : REQUÊTE D'AUDIT PAR FENÊTRAGE TEMPOREL (WINDOW FUNCTION)
-- Objectif : Afficher chaque alerte avec l'horodatage de l'alerte précédente
-- émise par le MÊME demandeur, pour la MÊME marque et la MÊME pièce.
-- Indice : Utiliser LAG(created_at) OVER (PARTITION BY ... ORDER BY ...)
-- ============================================================================

WITH Analyse_Rafales AS (
    SELECT 
        id,
        demandeur_id,
        marque_concernee,
        piece_concernee,
        created_at,
        -- TODO : Compléter l'instruction LAG ci-dessous
        NULL::timestamptz AS alerte_precedente
    FROM public."Alertes"
)
SELECT 
    id,
    demandeur_id,
    marque_concernee,
    piece_concernee,
    created_at,
    alerte_precedente,
    (created_at - alerte_precedente) AS ecart_temps
FROM Analyse_Rafales
WHERE alerte_precedente IS NOT NULL 
  -- TODO : Ajouter la condition d'écart strictement inférieur à 2 minutes
;


-- ============================================================================
-- TODO 2 : PURGE TRANSACTIONNELLE ATOMIQUE DES DOUBLONS
-- Objectif : Supprimer uniquement les lignes identifiées comme doublons (< 2 min)
-- tout en préservant l'alerte initiale de chaque rafale.
-- ============================================================================

BEGIN;

-- TODO : Écrire la requête DELETE en s'appuyant sur la CTE précédente

COMMIT;


-- ============================================================================
-- TODO 3 : BOUCLIER PRÉVENTIF EN PRODUCTION (TRIGGER PL/pgSQL)
-- Objectif : Intercepter toute future tentative d'INSERTION dans les 2 minutes
-- et lever une exception explicite ('Doublon détecté sous 120 secondes').
-- ============================================================================

CREATE OR REPLACE FUNCTION public.verifier_doublon_alerte()
RETURNS TRIGGER AS $$
DECLARE
    dernier_envoi timestamptz;
BEGIN
    -- TODO : Rechercher le created_at le plus récent pour ce demandeur/marque/pièce

    -- TODO : Si (NEW.created_at - dernier_envoi) < interval '2 minutes', lever RAISE EXCEPTION

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- TODO : Attacher le trigger BEFORE INSERT sur public."Alertes"
