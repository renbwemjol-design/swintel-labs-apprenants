# 🏗️ LAB INTENSIF : TP 2.8 — ENTREPÔT OLAP EN ÉTOILE & CONTENEURISATION DOCKER
## Département : Data, IA & Edge Systems — Projet Fil Rouge Swintel (Semestre 2)
## Module associé : Module 2.5 — Entrepôts OLAP (DuckDB/Parquet/dbt) & Conteneurisation Docker
## Durée : 4 heures cron (13h30 - 17h30) | Modalité : 100 % Individuel

---

## 🎯 1. CONTEXTE TERRAIN (DÉCOUPLAGE OLAP & PORTABILITÉ CONTENEURISÉE)
Pour éviter de ralentir les ventes en direct à Camp Yabassi, les analyses décisionnelles de **Swintel** doivent être isolées dans un **modèle dimensionnel en étoile** (`Fait_Transactions` + `Dim_Magasins` + `Dim_Temps`) et packagées dans un conteneur reproductible via un **`Dockerfile` multi-stage** (sans secrets codés en dur ni privilèges `root` inutiles).

---

## 🛠️ 2. VOTRE MISSION D'INGÉNIERIE (AGRÉGATION CUBE OLAP & AUDIT DOCKERFILE)
Complétez `tp_2_8_starter.ts` (Deno / TypeScript) pour orchestrer le cube analytique et valider l'architecture conteneur :
* **`TODO 1` (Lecture Cube OLAP `vue_olap_cube_swintel`) :** Interroger la vue analytique, calculer le chiffre d'affaires cumulé (`1 100 000 FCFA` attendus) et identifier le `quartier_leader` (`Camp Yabassi`).
* **`TODO 2` (Validation `Dockerfile` Multi-Stage) :** Contrôler la présence des directives `FROM ... AS builder`, `USER` non-root et `HEALTHCHECK`.
* **`TODO 3` (Télémétrie Cloud) :** Insérer le bilan dans `public."AuditOlapDocker"`.

---

## 📁 3. FICHIERS MIS À DISPOSITION
* `seed_tp_2_8.sql` : Script SQL créant le schéma en étoile (`Dim_Magasins`, `Dim_Temps`, `Fait_Transactions`), la vue `vue_olap_cube_swintel` et `public."AuditOlapDocker"`.
* `tp_2_8_starter.ts` : Squelette Deno/TypeScript contenant les zones `TODO 1`, `TODO 2` et `TODO 3` à exécuter avec `deno run --allow-net --allow-env`.

---

## ⚖️ 4. CRITÈRES DE RECETTE TECHNIQUE (17H15 PILE)
1. **Agrégation Cube OLAP (7 pts) :** Chiffre d'affaires cumulé exact (`1 100 000 FCFA`) et identification de `Camp Yabassi` comme quartier leader (`655 000 FCFA`).
2. **Audit `Dockerfile` Multi-Stage & Télémétrie (7 pts) :** Validation des directives de sécurité Docker (`builder`, `USER`, `HEALTHCHECK`) et enregistrement dans `public."AuditOlapDocker"`.
3. **Défense Orale & Architecture Kimball/Docker (6 pts) :** Explication au tableau de la différence OLTP vs OLAP (stockage ligne vs colonnaire Parquet) et du gain d'un build multi-stage.

---

## 📚 5. RESSOURCES AUTORISÉES (BILINGUES EN / FR)
* 🇬🇧 **Data & Conteneurs :** **Ralph Kimball** (*The Data Warehouse Toolkit*), **DuckDB & Apache Parquet Docs** & **Docker Official Docs** (*Multi-stage builds & Best practices*).
* 🇫🇷 **Francophones :** **INRIA / CNAM** (*Entrepôts de données et modélisation multidimensionnelle OLAP*) & **ANSSI** (*Recommandations de sécurité relatives au déploiement de conteneurs*).
