# 🔬 LAB INTENSIF : TP 2.4 — LE « SABRAGE DU SEQUENTIAL SCAN SUR LE HUB »
## Département : Data, IA & Edge Systems — Projet Fil Rouge Swintel (Semestre 2)
## Module associé : Module 2.4 — Vitesse d'Exécution et Indexation Avancée
## Durée : 4 heures cron (13h30 - 17h30) | Modalité : 100 % Individuel

---

## 🎯 1. CONTEXTE TERRAIN (BOURSE EN DIRECT DU HUB, CAMP YABASSI)
Dans `lib/hub_alertes.dart`, le flux temps réel affiche les dernières demandes du marché triées par date décroissante (`ORDER BY created_at DESC LIMIT 20`). Lorsque la table atteint **100 000 alertes**, l'absence d'index oblige PostgreSQL à exécuter un balayage séquentiel complet (*Sequential Scan* en $\mathcal{O}(N)$) suivi d'un tri lourd, saturant le CPU serveur. Vous devez déployer l'index B-Tree descendant optimal pour faire chuter la latence sous **5 ms**.

---

## 🛠️ 2. VOTRE MISSION D'INGÉNIERIE (SQL POSTGRESQL)
Vous devez mesurer la dégradation sur 100 000 lignes dans `public."AlertesHub_Test"`, poser l'index B-Tree descendant et prouver le gain de vitesse via `EXPLAIN (ANALYZE, BUFFERS)`.

### Étape 1 : Injection des 100 000 Alertes
1. Ouvrez le **SQL Editor** de votre projet Supabase et exécutez `seed_tp_2_4.sql`.
2. Ouvrez `tp_2_4_starter.sql` et repérez les 3 zones `TODO`.

### Étape 2 : Diagnostic Avant Index & Déploiement B-Tree (`TODO 1` & `TODO 2`)
* **`TODO 1` (Diagnostic Initial) :** Exécuter `EXPLAIN (ANALYZE, BUFFERS)` sur `SELECT id, created_at, demandeur_id, statut_alerte, marque_concernee, piece_concernee FROM public."AlertesHub_Test" ORDER BY created_at DESC LIMIT 20;` et relever le coût du `Seq Scan` + `Sort`.
* **`TODO 2` (Indexation B-Tree Descendante) :** Déployer `CREATE INDEX idx_alertes_created_at_desc ON public."AlertesHub_Test" (created_at DESC);` puis mettre à jour les statistiques avec `ANALYZE public."AlertesHub_Test";`.

### Étape 3 : Preuve de Latence < 5 ms Après Index (`TODO 3`)
Relancez `EXPLAIN (ANALYZE, BUFFERS)` sur la même requête `ORDER BY created_at DESC LIMIT 20` et vérifiez la disparition totale du `Sort` au profit de `Index Scan using idx_alertes_created_at_desc` en moins de **5 ms**.

---

## 📁 3. FICHIERS MIS À DISPOSITION
* `seed_tp_2_4.sql` : Script SQL générant 100 000 alertes dans `public."AlertesHub_Test"`.
* `tp_2_4_starter.sql` : Squelette SQL contenant les 3 zones `TODO` à compléter et exécuter dans Supabase.

---

## ⚖️ 4. CRITÈRES DE RECETTE TECHNIQUE (17H15 PILE)
1. **Déploiement Index B-Tree Descendant (6 pts) :** `idx_alertes_created_at_desc` actif sur `(created_at DESC)` avec `ANALYZE` exécuté.
2. **Preuve `EXPLAIN ANALYZE` < 5 ms (6 pts) :** Le plan passe d'un `Seq Scan` (~35-90 ms) à un `Index Scan` en **< 5 ms** (0 tri disque/RAM).
3. **Rigueur et Défense Orale (8 pts) :** Explication mathématique de la complexité $\mathcal{O}(N)$ vs $\mathcal{O}(\log_B N)$, de la hauteur d'un B-Tree et de l'intérêt des index partiels.

---

## 📚 5. RESSOURCES AUTORISÉES (BILINGUES EN / FR)
* 🇬🇧 **Universités & Livres :** **Stanford CS193** (*Database Tuning*), **CMU 15-415** (*B-Tree Indexing Architectures*) & **Markus Winand** (*SQL Performance Explained* / *Use-The-Index-Luke.com*).
* 🇬🇧 **Docs :** **PostgreSQL Official Docs** (*B-Tree Indexes & `EXPLAIN (ANALYZE, BUFFERS)`*).
* 🇫🇷 **Francophones :** **INRIA / CNAM** (*Structures d'Indexation et Arbres B*) & **Documentation PostgreSQL FR**.
* 🤖 **Copilote IA :** Autorisé pour la vérification syntaxique, mais toute incapacité à justifier le plan d'exécution entraînera l'invalidation du TP.
