# 🔬 LAB INTENSIF : TP BONUS 2.6 — MOTEUR « COURTAGE MATCH » (< 10 MS) & RADAR GPS
## Département : Data, IA & Edge Systems — Projet Fil Rouge Swintel
## Module associé : Module 2.4 (Approfondissement Indexation GIN Module 1.3 GPS) — Optimisation, Indexation B-Tree / GIN & Requêtes Géospatiales
## Durée : 4 heures cron (13h30 - 17h30) | Modalité : 100 % Individuel

---

## 🎯 1. CONTEXTE TERRAIN (SCÉNARIO COMPTOIR CAMP YABASSI)
Un client **X** se présente au comptoir du gérant **G1** (*Ets Kamga Auto Pièces*, Camp Yabassi, `lat = 4.0511`, `lng = 9.7085`) et demande : *« Amortisseur de Range Rover 2010 »*.

G1 n'a pas la pièce en stock. Il ouvre l'APK **SWINTEL - RÉSEAU PIÈCES AFRIQUE**, dicte son alerte vocale et appuie sur **« Propulser l'alerte »**. En moins de **10 millisecondes**, la base PostgreSQL doit afficher sur l'écran **« SWINTEL - Courtage Match »** la liste des magasins spécialisés (`statut = 'certifie'`) situés à une distance raisonnable (**rayon $\leq 5$ km**, excluant ainsi les boutiques trop lointaines comme Bonabéri).

---

## 🛠️ 2. VOTRE MISSION D'INGÉNIERIE
Optimisez le catalogue `public."Magasins"` et le journal `public."Alertes"` pour garantir une latence sous les 10 millisecondes.

### Étape 1 : Déploiement & Audit Initial (`TODO 1`)
* Exécutez `seed_tp_1_3.sql` pour peupler la flotte de boutiques à Douala (Camp Yabassi, Bonakouamouang, Akwa, Bassa et Bonabéri) ainsi qu'un historique de 50 000 alertes.
* Mesurez le coût brut d'une recherche `ILIKE '%Range Rover%'` via `EXPLAIN ANALYZE`.

### Étape 2 : Indexation Composite B-Tree & Textuelle GIN (`TODO 2`)
* Activez l'extension `pg_trgm` et créez un index inversé **GIN** sur `specialite_marque` (`gin_trgm_ops`).
* Créez un index composite **B-Tree** sur `public."Alertes" (statut_alerte, created_at DESC)` pour accélérer l'écran **« Hub Alertes (Flux Direct) »**.

### Étape 3 : Radar Géospatial « Courtage Match » (`TODO 3`)
* Écrivez la fonction SQL `distance_km(lat1, lng1, lat2, lng2)` implémentant la formule sphérique de **Haversine**.
* Écrivez la requête finale renvoyant les spécialistes `'certifie'` de `Range Rover` situés à **$\leq 5$ km** de **G1** (`4.0511, 9.7085`), triés du plus proche au plus éloigné.

---

## 📁 3. FICHIERS MIS À DISPOSITION
* `seed_tp_1_3.sql` : Flotte des boutiques de Douala (`public."Magasins"`) et générateur de 50 000 alertes (`public."Alertes"`).
* `tp_1_3_starter.sql` : Squelette de code contenant les zones `TODO 1 / 2 / 3` à compléter.

---

## ⚖️ 4. CRITÈRES DE RECETTE TECHNIQUE (17H15 PILE)
Lors du passage du Coach Technique sur votre poste, votre travail sera évalué selon le barème officiel (`SWINTEL_EVALUATION.md`) :
1. **Performance Indexée (6 pts) :** Le plan `EXPLAIN ANALYZE` prouve l'utilisation des index **GIN** et **B-Tree** (disparition du `Seq Scan` sur les 50 000 alertes).
2. **Précision du Radar GPS (6 pts) :** La requête « Courtage Match » renvoie exactement les **2 spécialistes certifiés** de Range Rover situés à $\leq 5$ km de Camp Yabassi (en excluant Bonabéri à ~8 km et les boutiques non certifiées).
3. **Rigueur et Défense orale (8 pts) :** Capacité à expliquer la différence structurelle entre un arbre **B-Tree** et un index inversé **GIN**, ainsi que la formule de Haversine.

---

## 📚 5. RESSOURCES AUTORISÉES (BILINGUES EN / FR)
* 🇬🇧 **Indexation & Performance :** **PostgreSQL Official Docs** (*Index Types: B-Tree & GIN*, *`EXPLAIN`*, *`pg_trgm`*) & **Use The Index, Luke!** (Markus Winand).
* 🇬🇧 **Géospatial :** **PostGIS Documentation** (*Spatial Reference Systems & Distance Calculations*).
* 🇫🇷 **Documentation PostgreSQL en Français :** *Traduction officielle PostgreSQL FR — Les index, les trigrammes (`pg_trgm`) et les plans d'exécution `EXPLAIN ANALYZE`*.
* 🇫🇷 **Guides Francophones :** **Dalibo** (*Optimisation des requêtes PostgreSQL*) & **SQL.sh** (*Indexation et performance SQL*).
* 🤖 **Copilote IA :** Autorisé pour la vérification syntaxique, mais toute incapacité à justifier le code généré entraînera l'invalidation du TP.

> 💡 **Astuce SQL Editor Supabase :** Pour afficher le plan `EXPLAIN ANALYZE` sans qu'il soit masqué par une requête suivante, **surlignez uniquement les 5 lignes du `EXPLAIN ANALYZE`** avec votre souris avant de cliquer sur **Run**.
