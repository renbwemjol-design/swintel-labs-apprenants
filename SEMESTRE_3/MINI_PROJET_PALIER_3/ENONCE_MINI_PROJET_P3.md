# 🏆 MINI-PROJET FIN SEMESTRE 3 : L'ENGIN LOCAL D'EMBEDDINGS & SIMILARITÉ COSINUS (`pgvector` + `HNSW`)
## Département : Data, IA & Edge Systems — Projet Fil Rouge Swintel (Semestre 3)
## Semaines associées : Semaines 18 à 21 (Mois 11 — 4 Semaines) | Modalité : En Binômes

---

## 🎯 1. CONTEXTE TERRAIN (RECHERCHE SÉMANTIQUE DE PIÈCES À CAMP YABASSI)
Lorsqu'un client de Douala dicte *« le truc qui refroidit le moteur devant »* alors que le catalogue du magasin enregistre *« Radiateur de refroidissement aluminium »*, la recherche textuelle classique échoue faute de mots communs. Vous devez bâtir le moteur sémantique vectoriel de Swintel sous PostgreSQL (`pgvector`) accéléré par un graphe navigable hiérarchique **`HNSW`**, garantissant un appariement par similarité cosinus en moins de **`15 ms`**.

---

## 🛠️ 2. VOTRE MISSION D'INGÉNIERIE (PGVECTOR, HNSW & RPC SUPABASE)
Complétez `mini_projet_p3_starter.sql` pour déployer l'indexation vectorielle et la fonction d'appariement :
* **`TODO 1` (Index Vectoriel `HNSW`) :** Créer un index `HNSW` nommé `idx_catalogue_hnsw_cosinus` sur `public."CatalogueVectorielSwintel"(embedding vector_cosine_ops)` avec les hyperparamètres `m = 16` et `ef_construction = 64`.
* **`TODO 2` (Fonction RPC `rechercher_pieces_semantiques`) :** Créer une fonction SQL/PLpgSQL prenant un vecteur requête `query_embedding vector(8)` et un seuil `seuil_min float default 0.70`, calculant la similarité cosinus `1 - (embedding <=> query_embedding)` et retournant le Top-3 trié par similarité décroissante.
* **`TODO 3` (Recette Sémantique, Benchmark `< 15 ms` & Audit Cloud) :** Tester l'appariement sur un symptôme vernaculaire (*« truc qui refroidit moteur devant »*), vérifier avec `EXPLAIN ANALYZE` une latence serveur **$< 15\text{ ms}$** et enregistrer le résultat dans `public."AuditRechercheSemantique"`.

---

## 📁 3. FICHIERS MIS À DISPOSITION
* `seed_mini_projet_p3.sql` : Script SQL activant `pgvector`, créant `public."CatalogueVectorielSwintel"` (8 pièces de Camp Yabassi vectorisées en 8D) et `public."AuditRechercheSemantique"`.
* `mini_projet_p3_starter.sql` : Squelette SQL contenant les zones `TODO 1`, `TODO 2` et `TODO 3` à compléter dans le SQL Editor Supabase (`banc-essai-jour-3`).

---

## ⚖️ 4. CRITÈRES DE RECETTE TECHNIQUE & SOUTENANCE (SUR 20 POINTS)
1. **Indexation Vectorielle `HNSW` & RPC `pgvector` (7 pts) :** Index `HNSW` configuré avec `vector_cosine_ops` (`m = 16`, `ef_construction = 64`) et fonction `rechercher_pieces_semantiques` exposée en RPC Supabase.
2. **Précision Sémantique, Latence `< 15 ms` & Audit Cloud (7 pts) :** Appariement exact de `'OEM-TY-005'` (*Radiateur de refroidissement aluminium*) avec similarité cosinus `> 0.98`, temps d'exécution serveur `< 15 ms` et ligne insérée dans `public."AuditRechercheSemantique"`.
3. **Soutenance Orale en Binôme (6 pts) :** Démonstration au tableau de la formule de similarité cosinus, du lien avec la distance euclidienne sur vecteurs normalisés $L_2$, et du compromis rappel/latence des graphes `HNSW` (`ef_search`).

---

## 📚 5. RESSOURCES AUTORISÉES (BILINGUES EN / FR)
* 🇬🇧 **Articles & Docs :** **Malkov & Yashunin (2018)** (*Efficient and robust approximate nearest neighbor search using Hierarchical Navigable Small World graphs*), **Stanford CS224N / CS276** (*Dense Vector Retrieval*) & **pgvector Official Documentation** (*HNSW Indexing & Cosine Distance*).
* 🇫🇷 **Francophones :** **INRIA** (*Recherche des plus proches voisins en grande dimension et graphes de proximité*) & **Documentation PostgreSQL / Supabase FR** (*Extensions vectorielles et fonctions RPC*).
