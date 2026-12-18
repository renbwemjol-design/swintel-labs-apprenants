# 🛰️ LAB INTENSIF : TP 4.1 — LA MUTATION SPATIALE GIST SOUS POSTGIS
## Département : Data, IA & Edge Systems — Projet Fil Rouge Swintel (Semestre 4)
## Module associé : Module 4.1 — Traitement Spatial Avancé & Topologie Géospatiale
## Durée : 4 heures cron (13h30 - 17h30) | Modalité : 100 % Individuel

---

## 🎯 1. CONTEXTE TERRAIN (ÉLIMINATION DU CALCUL HAVERSINE CLIENT DANS `swintel_radar.dart`)
Dans `lib/swintel_radar.dart`, chaque terminal mobile exécute deux requêtes réseau séparées puis calcule manuellement la distance sphérique de Haversine (`_calculerDistanceHaversine`) pour vérifier si un magasin est proche. Vous devez migrer ce filtrage géospatial côté PostgreSQL / PostGIS via un type géométrique natif **`SRID 4326`** et un index spatial **`GIST`** garantissant un filtrage dans un rayon de **`5 km`** en moins de **`5 ms`**.

---

## 🛠️ 2. VOTRE MISSION D'INGÉNIERIE (POSTGIS, INDEX `GIST` & RPC `ST_DWITHIN`)
Complétez `tp_4_1_starter.sql` pour déployer l'infrastructure spatiale serveur :
* **`TODO 1` (Migration Géographique `SRID 4326` & Index `GIST`) :** Ajouter une colonne `geog geography(Point, 4326)` à `public."Magasins"`, la peupler via `ST_SetSRID(ST_MakePoint(lng, lat), 4326)::geography` et créer l'index spatial `idx_magasins_geog_gist` (`USING GIST (geog)`).
* **`TODO 2` (Fonction RPC Sargable `filtrer_magasins_rayon_5km`) :** Créer une fonction `STABLE` filtrant `statut = 'actif'` et utilisant **`ST_DWithin`** (`rayon_m = 5000.0`), retournant les magasins triés par `distance_metres` croissante.
* **`TODO 3` (Recette Topologique, Benchmark `< 5 ms` & Audit Cloud) :** Tester depuis Camp Yabassi (`lat = 4.0511, lng = 9.7085`), vérifier avec `EXPLAIN ANALYZE` une latence **$< 5\text{ ms}$** et enregistrer le résultat dans `public."AuditSpatialSwintel"`.

---

## 📁 3. FICHIERS MIS À DISPOSITION
* `seed_tp_4_1.sql` : Script SQL activant `postgis`, créant `public."Magasins"` (6 boutiques à Douala dont 4 à `< 5 km` et 2 au-delà de `5 km` à Bonabéri et Japoma) et `public."AuditSpatialSwintel"`.
* `tp_4_1_starter.sql` : Squelette SQL contenant les zones `TODO 1`, `TODO 2` et `TODO 3` à compléter dans le SQL Editor Supabase (`banc-essai-jour-3`).

---

## ⚖️ 4. CRITÈRES DE RECETTE TECHNIQUE (17H15 PILE)
1. **Migration `SRID 4326` & Index `GIST` (7 pts) :** Colonne `geog geography(Point, 4326)` peuplée dans l'ordre exact `(lng, lat)` et index spatial `idx_magasins_geog_gist` déployé.
2. **Exactitude Topologique & Latence `< 5 ms` (7 pts) :** La fonction `filtrer_magasins_rayon_5km(4.0511, 9.7085)` retourne exactement **4 magasins** (excluant `'Dépôt Bonabéri Rail'` et `'Comptoir Japoma Stade'`), s'exécute en **`< 5 ms`** et insère la preuve dans `public."AuditSpatialSwintel"`.
3. **Défense Orale & Théorie Spatiale (6 pts) :** Démonstration au tableau des rectangles englobants minimums (**MBR**), de l'élagage **R-Tree / GIST** et de la différence sargable entre `ST_DWithin` et `ST_Distance <= 5000`.

---

## �� 5. RESSOURCES AUTORISÉES (BILINGUES EN / FR)
* ��🇧 **Universités & Docs :** **Stanford CS260 / CS368** (*Computational Geometry & Spatial Data Structures*), **Antonin Guttman (1984)** (*R-Trees: A Dynamic Index Structure for Spatial Searching*) & **PostGIS Official Documentation** (*Spatial Indexing `GIST` & `ST_DWithin`*).
* 🇫🇷 **Francophones :** **IGN France** (*Systèmes de coordonnées géodésiques WGS 84 / SRID 4326*) & **Documentation PostgreSQL / PostGIS FR** (*Indexation GiST et requêtes de proximité*).
