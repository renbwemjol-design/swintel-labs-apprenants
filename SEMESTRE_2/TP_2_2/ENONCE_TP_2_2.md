# 🔬 LAB INTENSIF : TP 2.2 — LE « CALCULATEUR DE CHIFFRE D'AFFAIRES EN SOUTE RÉACTIVE »
## Département : Data, IA & Edge Systems — Projet Fil Rouge Swintel (Semestre 2)
## Module associé : Module 2.2 — Analyse de Données et Tableaux de Bord / BI
## Durée : 4 heures cron (13h30 - 17h30) | Modalité : 100 % Individuel

---

## 🎯 1. CONTEXTE TERRAIN (PILOTAGE FINANCIER GÉRANT, DOUALA)
Dans `lib/dashboard.dart`, chaque gérant de Camp Yabassi souhaite suivre en temps réel son chiffre d'affaires cumulé (`montant_exact`) généré par ses ventes conclues (`resultat_deal = 'gagne'`), ventilé entre les ventes au comptoir (`presentiel`) et les ventes par téléphone (`distanciel`). Télécharger 5 000 lignes brutes sur un smartphone Android sature le réseau ; le calcul doit être exécuté côté PostgreSQL en moins de **20 ms**.

---

## 🛠️ 2. VOTRE MISSION D'INGÉNIERIE (SQL POSTGRESQL)
Vous devez accélérer et coder la requête analytique BI de `public."AlertesBI_Test"` (5 000 transactions) dans le SQL Editor de Supabase.

### Étape 1 : Injection des 5 000 Transactions
1. Ouvrez le **SQL Editor** de votre projet Supabase et exécutez `seed_tp_2_2.sql`.
2. Ouvrez `tp_2_2_starter.sql` et observez les 3 zones `TODO`.

### Étape 2 : Indexation Couvrante & Requête Ventilée (`TODO 1` & `TODO 2`)
* **`TODO 1` (Index Couvrant) :** Créer un index composite couvrant `idx_alertes_bi_gerant` sur `(demandeur_id, resultat_deal)` incluant `INCLUDE (type_flux, montant_exact)` pour activer un *Index-Only Scan*.
* **`TODO 2` (Agrégation BI Ventilée) :** Calculer pour `demandeur_id = '237699000001'` et `resultat_deal = 'gagne'` le nombre de deals (`COUNT(*)`) et le chiffre d'affaires cumulé (`COALESCE(SUM(montant_exact), 0)`), regroupés par `type_flux`.

### Étape 3 : Preuve de Latence < 20 ms via `EXPLAIN ANALYZE` (`TODO 3`)
Exécutez `EXPLAIN (ANALYZE, BUFFERS)` sur votre requête d'agrégation BI et vérifiez que le plan utilise `Index Only Scan using idx_alertes_bi_gerant` avec un `Execution Time` strictement inférieur à **20 ms**.

---

## 📁 3. FICHIERS MIS À DISPOSITION
* `seed_tp_2_2.sql` : Script SQL générant 5 000 transactions dans `public."AlertesBI_Test"`.
* `tp_2_2_starter.sql` : Squelette SQL contenant les 3 zones `TODO` à compléter et exécuter dans Supabase.

---

## ⚖️ 4. CRITÈRES DE RECETTE TECHNIQUE (17H15 PILE)
1. **Exactitude Comptable BI (6 pts) :** Ventilation exacte du chiffre d'affaires (`COALESCE(SUM(montant_exact), 0)`) et du volume de deals entre `presentiel` et `distanciel` pour le gérant `'237699000001'`.
2. **Performance Serveur < 20 ms (6 pts) :** `EXPLAIN ANALYZE` confirme un *Index-Only Scan* via `idx_alertes_bi_gerant` en **< 20 ms**.
3. **Rigueur et Défense Orale (8 pts) :** Explication de la différence entre *Index Scan* et *Index-Only Scan* (`INCLUDE`), du rôle de `COALESCE` et du filtrage d'autorité par session.

---

## 📚 5. RESSOURCES AUTORISÉES (BILINGUES EN / FR)
* 🇬🇧 **Universités & Livres :** **UC Berkeley CS186** (*Query Optimization*), **CMU 15-445** (*Covering Indexes & Index-Only Scans*) & **Henrietta Dombrovskaya** (*PostgreSQL Query Optimization*).
* 🇬🇧 **Docs & Certifications :** **PostgreSQL Official Docs** (`CREATE INDEX ... INCLUDE` & `EXPLAIN ANALYZE`) & **Google Cloud Professional Data Engineer**.
* 🇫🇷 **Francophones :** **INRIA / CNAM** (*Requêtes Analytiques OLAP et Optimisation SQL*) & **Documentation PostgreSQL FR**.
* 🤖 **Copilote IA :** Autorisé pour la vérification syntaxique, mais toute incapacité à justifier le plan d'exécution entraînera l'invalidation du TP.
