# 🔬 LAB INTENSIF : TP 3.14 — LE SABRAGE DU N+1 QUERY (`vue_fiabilite_magasins`)
## Département : Data, IA & Edge Systems — Projet Fil Rouge Swintel (Semestre 3)
## Module associé : Module 3.4 — Optimisation des Requêtes Distribuées & Algèbre Relationnelle
## Durée : 4 heures cron (13h30 - 17h30) | Modalité : 100 % Individuel

---

## 🎯 1. CONTEXTE TERRAIN (GOULET RÉSEAU 3G/4G DANS `lib/moteur_courtage.dart`)
Lorsqu'un courtier Swintel diffuse une alerte à Camp Yabassi, l'APK récupère la liste des $N$ magasins actifs puis exécute **une requête HTTP par magasin** sur `public."BonusCourtage"` pour calculer son score cumulé. Sur le réseau mobile de Douala, $1 + N$ allers-retours séquentiels figent l'écran pendant plusieurs secondes. Vous devez sabrer ce goulot d'étranglement en déportant l'agrégation côté PostgreSQL via une vue SQL indexée.

---

## 🛠️ 2. VOTRE MISSION D'INGÉNIERIE (POSTGRESQL / SUPABASE)
Complétez `tp_3_14_starter.sql` pour remplacer les $N+1$ requêtes réseau par **1 seule lecture agrégée** :
* **`TODO 1` (Index de Jointure) :** Créer un index B-Tree `idx_bonus_magasin_cible_nom` sur `public."BonusCourtage"(magasin_cible_nom)` afin d'accélérer la jointure sur le nom du magasin.
* **`TODO 2` (Vue Cloud `public.vue_fiabilite_magasins`) :** Joindre `public."Magasins"` (`m`) et `public."BonusCourtage"` (`b`) via un **`LEFT JOIN`**, filtrer uniquement `m.statut = 'actif'`, et exposer `id`, `nom`, `specialite_marque`, `specialite_type`, `telephone`, `adresse`, `lat`, `lng`, `nb_deals` (`COUNT(b.id)`) et `score_total` (`COALESCE(SUM(b.points_gagnes), 0)`).
* **`TODO 3` (Recette & Plan d'Exécution) :** Interroger la vue triée par `score_total DESC, nom ASC` et vérifier avec `EXPLAIN ANALYZE` que le temps d'exécution serveur est **$< 2\text{ ms}$**.

---

## 📁 3. FICHIERS MIS À DISPOSITION
* `seed_tp_3_14.sql` : Script SQL créant `public."Magasins"` (5 magasins de Douala dont 1 neuf à `0` bonus et 1 `'inactif'`) et `public."BonusCourtage"`.
* `tp_3_14_starter.sql` : Squelette SQL contenant les balises `TODO 1`, `TODO 2` et `TODO 3` à compléter dans le SQL Editor Supabase (`banc-essai-jour-3`).

---

## ⚖️ 4. CRITÈRES DE RECETTE TECHNIQUE (17H15 PILE)
1. **Exactitude Relationnelle (`LEFT JOIN` & Agrégation) (8 pts) :** La vue retourne exactement **4 magasins actifs** (excluant `'Ancien Dépôt Bonabéri'`), conserve `'Nouveau Comptoir Ndokoti'` avec `nb_deals = 0` et `score_total = 0`, et classe `'Ets Kamga Pièces'` en tête (`nb_deals = 3`, `score_total = 35`).
2. **Performance Serveur & Indexation (`EXPLAIN ANALYZE`) (6 pts) :** Index B-Tree présent sur `magasin_cible_nom` et exécution de la vue sous **`2.0 ms`** en une seule requête REST.
3. **Défense Orale & Complexité Réseau (6 pts) :** Démonstration du passage d'une latence $\mathcal{O}(N \cdot \text{RTT})$ à $\mathcal{O}(1 \cdot \text{RTT})$, et explication de la différence entre `INNER JOIN` vs `LEFT JOIN` et `COUNT(*)` vs `COUNT(b.id)`.

---

## 📚 5. RESSOURCES AUTORISÉES (BILINGUES EN / FR)
* 🇬🇧 **Universités & Docs :** **CMU 15-445** (*Database Systems — Join Algorithms & Query Optimization*), **Stanford CS145** (*Relational Algebra & Views*) & **PostgreSQL Official Documentation** (*CREATE VIEW & EXPLAIN ANALYZE*).
* 🇫🇷 **Francophones :** **INRIA / Université Paris-Saclay** (*Optimisation de requêtes relationnelles et plans d'exécution*) & **PostgreSQLFR** (*Vues, jointures externes et agrégats*).
