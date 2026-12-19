# 🏛️ PROGRAMME TECHNIQUE : SEMESTRE 2 — RAFFINEMENT SÉMANTIQUE & ANALYSE MÉTIER
## Projet Fil Rouge : Écosystème Swintel Automotive Network (Douala, Zone CEMAC)
## Direction Scientifique & CTO : Major RJ (Enseignant-Chercheur en Mathématiques Appliquées)

## 🪵 SECTION III : SEMESTRE 2 (Mois 4 à 6 — 12 Semaines) — Raffinement Sémantique & Analyse Métier
*Focus : Transition entre données brutes bruitées et indicateurs à haute vitesse. Algorithmique de chaînes, théorie des langages formels, Business Intelligence et mathématiques de l'indexation.*

### 🛠️ Module 2.1 : Data Cleaning et Algorithmique de Chaînes (Semaines 1 à 2 — Mois 4)
* **Programme :** Théorie de la qualité textuelle, Automates finis & RegEx, Normalisation canonique Unicode NFD, prévention du *Catastrophic Backtracking* ($\mathcal{O}(2^N)$), Analyse Lexicale par Règles (*Rule-Based NLP*) et fallbacks sémantiques (`whisper-transcribe/index.ts`).
* **TP 2.1 (4h cron) — Le Purgeur de Saisie Textuelle sous Google IDX :** Fonction TypeScript/Deno appliquant `.normalize("NFD").replace(/[\u0300-\u036f]/g, "")` et un dictionnaire de synonymes du goudron (`"amortiseur"`, `"amotiseur"` $\rightarrow$ `'Amortisseur'`) en moins de 15 ms.

### 🛠️ Module 2.2 : Analyse de Données et Tableaux de Bord / BI (Semaines 3 à 4 — Mois 4)
* **Programme :** Agrégations SQL avancées (`SUM`, `AVG`, `COUNT`), taux de transformation des deals, classification `raison_echec`, segmentation `tranche_prix`, découplage asynchrone et filtrage par session (`dashboard.dart`, `ecran_admin.dart`).
* **TP 2.2 (4h cron) — Le Calculateur de Chiffre d'Affaires en Soute Réactive :** Requête analytique SQL calculant le CA cumulé (`montant_exact`) ventilé par flux (`presentiel` vs `distanciel`) en moins de 20 ms sous charge de 5 000 lignes.

### 🛠️ Module 2.3 : Résilience des Flux Multimédias et Image Fallbacks (Semaines 5 à 6 — Mois 5)
* **Programme :** Diagnostics de latence 2G/3G/4G, suivi `loadingProgress`, *Fallback UI* (`errorBuilder` sur HTTP 404/liens morts), pré-chargement audio (`setUrl(..., preload: true)`) et libération RAM (`dispose()`) dans `main.dart` et `alerte_flash_vendeur.dart`.
* **TP 2.3 (4h cron) — Le Sniper d'Audio Orphelin et Nettoyeur de Cache :** Garantir sur `AlerteFlashVendeurScreen` l'arrêt immédiat du flux réseau et la libération mémoire à la milliseconde près lorsqu'un gérant quitte brusquement l'écran.

### 🛠️ Module 2.4 : Vitesse d'Exécution et Indexation Avancée (Semaines 7 à 8 — Mois 5)
* **Programme :** Plans d'exécution (`EXPLAIN ANALYZE`), *Sequential Scan* ($\mathcal{O}(N)$) vs *Index Scan* ($\mathcal{O}(\log N)$), Arbres B-Trees, index composites/partiels et *Selective Projections* (`hub_alertes.dart`, `ecran_admin.dart`).
* **TP 2.4 (4h cron) — Le Sabrage du Sequential Scan sur le Hub :** Injecter 100 000 alertes et déployer `CREATE INDEX idx_alertes_created_at_desc ON public."Alertes" (created_at DESC);` pour passer sous 5 ms.
* **TP 2.5 (4h cron) — Le Sabrage des Colonnes Fantômes :** Remplacer `select('*')` par des colonnes nommées dans `ecran_admin.dart` pour diviser par deux le poids JSON.

### 📁 Mini-Projet de Fin de Semestre 2 (Semaines 9 à 12 — Mois 6 — Durée : 1 Mois)
* **Nom du Projet :** L'Optimiseur de Soute et Tableau de Bord Décisionnel du Marché.
* **Mission (En Binômes) :** Remplacer tous les `.select('*')` par des projections sélectives, concevoir des index partiels PostgreSQL et créer des vues SQL agrégées (efficacité courtiers, délai moyen de clôture, CA cumulé) prouvant une réduction de **75 %** du CPU serveur et un affichage sous **30 ms**.

### 🏁 Bilan d'Étape & Livrables Projet Fil Rouge (Fin du Mois 6)
* **Passeport de Compétences :** Query Optimization (`EXPLAIN ANALYZE`), Indexation B-Tree, Algorithmique des chaînes formelles, Data Aggregation & BI, Error Interception Network I/O.
* **Métiers Praticables :** Data Cleaner, Data Quality Analyst, BI Developer, Query Optimization Specialist, Data Analyst.

---

### 🛠️ Module 2.5 : Entrepôts OLAP (DuckDB/Parquet/dbt) & Conteneurisation Docker (Semaines 9 à 12 — Mois 7)
* **Programme :** Séparation stricte **OLTP vs OLAP**, modélisation dimensionnelle (**Schéma en étoile Kimball** : table de faits `Fait_Transactions` + dimensions `Dim_Magasins`, `Dim_Temps`), formats colonnaires **Parquet**, moteur analytique **DuckDB**, transformations SQL **dbt**, et conteneurisation Linux (**`Dockerfile` multi-stage**, **`docker-compose`**, reverse-proxy TLS).
* **TP 2.8 (4h cron) — L'Entrepôt Analytique OLAP en Étoile & Service Conteneurisé :** Extraire les données transactionnelles Swintel vers un modèle décisionnel en étoile, exécuter une agrégation OLAP multi-dimensions sous `< 10 ms` et empaqueter le moteur analytique dans un conteneur reproductible.

### 🎓 Certification Intermédiaire S2 & Passerelle d'Admission Parallèle (Fin du Mois 8 — Semaine 16)
* **Certificat Délivré :** **Certificat S2 — Data Engineer & Analyste DevOps Junior** (Passeport vérifiable GitHub).
* **Métiers Exercables Immédiatement :** Data Engineer Junior, BI & Data Analyst, Spécialiste Qualité de Données, Administrateur Systèmes Conteneurisés (Docker).
* **Passerelle Externe vers le Semestre 3 (Majeures A, B ou C) :** Concours Sciences Dures + validation de l'**Épreuve Pratique de Positionnement S1+S2 (4h cron)** (SQL avancé `EXPLAIN ANALYZE`, OLAP, Docker, Python/TS et Git) + **Sas d'Intégration Swintel (3 jours)**.
