# 🏛️ PROGRAMME TECHNIQUE : DÉPARTEMENT "DATA, IA, CLOUD & CYBERSÉCURITÉ"
## Projet Fil Rouge : Écosystème Swintel Automotive Network (Douala, Zone CEMAC)
## Direction Scientifique & CTO : Major RJ (Enseignant-Chercheur en Mathématiques Appliquées)

---

## 🪵 SECTION III : SEMESTRE 2 (Mois 5 à 8 — 16 Semaines — Tronc Commun 2/2) — Data Engineering OLAP, BI & Conteneurs
*Focus : Transition entre données brutes bruitées, entrepôts décisionnels OLAP et services conteneurisés haute vitesse (12 semaines de modules/TP + 4 semaines de Mini-Projet S2 + Certification Métier).*

### 🛠️ Module 2.1 : Data Cleaning et Algorithmique de Chaînes
*   **Calendrier :** Semaines 1 à 2 (Mois 5)
*   **Programme :** Théorie de la qualité textuelle, Automates finis & RegEx, Normalisation canonique Unicode NFD, prévention du *Catastrophic Backtracking* ($\mathcal{O}(2^N)$), Analyse Lexicale par Règles (*Rule-Based NLP*) et fallbacks sémantiques.
*   **Code Swintel Fil Rouge :** Normalisation NFD et désaccentuation dans `whisper-transcribe/index.ts` :
    ```typescript
    const propre = texteBrut.normalize("NFD").replace(/[\u0300-\u036f]/g, "").toLowerCase();
    ```
*   **TP 2.1 (4h cron) — Le Purgeur de Saisie Textuelle sous Google IDX :** Fonction TypeScript/Deno appliquant la normalisation Unicode NFD et un dictionnaire de synonymes du goudron (`"amortiseur"`, `"amotiseur"` $\rightarrow$ `'Amortisseur'`) en moins de 15 ms.
*   **Ressources Bilingues du Module :** 🇬🇧 **MIT OpenCourseWare** (*Automata & Formal Languages*) & **Unicode Consortium** (*UAX #15 Normalization Forms*) | 🇫🇷 **INRIA** (*Algorithmique du texte et expressions régulières*).

### 🛠️ Module 2.2 : Analyse de Données et Tableaux de Bord / BI
*   **Calendrier :** Semaines 3 à 4 (Mois 5)
*   **Programme :** Agrégations SQL avancées (`SUM`, `AVG`, `COUNT`), taux de transformation des deals, classification `raison_echec`, segmentation `tranche_prix`, découplage asynchrone et filtrage par session.
*   **Code Swintel Fil Rouge :** Requête analytique de chiffre d'affaires ventilé par flux dans `dashboard.dart` et `ecran_admin.dart` :
    ```sql
    SELECT type_flux, SUM(montant_exact) AS ca_fcfa, COUNT(*) AS nb_deals FROM public."Alertes" WHERE statut_alerte = 'cloture' GROUP BY type_flux;
    ```
*   **TP 2.2 (4h cron) — Le Calculateur de Chiffre d'Affaires en Soute Réactive :** Requête analytique SQL calculant le CA cumulé (`montant_exact`) ventilé par flux (`presentiel` vs `distanciel`) en moins de 20 ms sous charge de 5 000 lignes.
*   **Ressources Bilingues du Module :** 🇬🇧 **UC Berkeley CS186** (*SQL Aggregations & Analytics*) & **PostgreSQL Docs** (*Aggregate Functions*) | 🇫🇷 **CNAM** (*Informatique Décisionnelle et Requêtes Analytiques SQL*).

### 🛠️ Module 2.3 : Résilience des Flux Multimédias et Image Fallbacks
*   **Calendrier :** Semaines 5 à 6 (Mois 6)
*   **Programme :** Diagnostics de latence 2G/3G/4G, suivi `loadingProgress`, *Fallback UI* (`errorBuilder` sur HTTP 404/liens morts), pré-chargement audio (`setUrl(..., preload: true)`) et libération RAM (`dispose()`).
*   **Code Swintel Fil Rouge :** Libération mémoire immédiate du lecteur audio dans `alerte_flash_vendeur.dart` :
    ```dart
    @override
    void dispose() { _audioPlayer.stop(); _audioPlayer.dispose(); super.dispose(); }
    ```
*   **TP 2.3 (4h cron) — Le Sniper d'Audio Orphelin et Nettoyeur de Cache :** Garantir sur `AlerteFlashVendeurScreen` l'arrêt immédiat du flux réseau et la libération mémoire à la milliseconde près lorsqu'un gérant quitte brusquement l'écran.
*   **Ressources Bilingues du Module :** 🇬🇧 **Flutter Official Docs** (*Image caching & Memory profiling*) | 🇫🇷 **Guide Flutter FR** (*Gestion du cycle de vie et optimisation réseau*).

### 🛠️ Module 2.4 : Vitesse d'Exécution et Indexation Avancée
*   **Calendrier :** Semaines 7 à 8 (Mois 6)
*   **Programme :** Plans d'exécution (`EXPLAIN ANALYZE`), *Sequential Scan* ($\mathcal{O}(N)$) vs *Index Scan* ($\mathcal{O}(\log N)$), Arbres B-Trees, index composites/partiels et *Selective Projections*.
*   **Code Swintel Fil Rouge :** Index B-Tree descendant et projection sélective dans `hub_alertes.dart` et `ecran_admin.dart` :
    ```sql
    CREATE INDEX idx_alertes_created_at_desc ON public."Alertes" (created_at DESC);
    ```
*   **TP 2.4 & TP 2.5 (4h cron chacun) — Sabrage du Sequential Scan (`< 5 ms`) & Sabrage des Colonnes Fantômes :** Déployer l'index B-Tree sous charge de 100 000 alertes et remplacer `select('*')` par des colonnes nommées pour diviser par deux le poids JSON.
*   **Ressources Bilingues du Module :** 🇬🇧 **CMU 15-445** (*B+Trees & Query Execution*) & **Use The Index, Luke!** | 🇫🇷 **Documentation PostgreSQL FR** (*Types d'index et EXPLAIN ANALYZE*).

### 🛠️ Module 2.5 : Entrepôts OLAP (DuckDB/Parquet/dbt) & Conteneurisation Docker
*   **Calendrier :** Semaines 9 à 12 (Mois 7)
*   **Programme :** Séparation stricte **OLTP vs OLAP**, modélisation dimensionnelle (**Schéma en étoile Kimball** : `Fait_Transactions`, `Dim_Magasins`, `Dim_Temps`), format colonnaire **Parquet**, moteur **DuckDB**, transformations **dbt**, et conteneurisation Linux (**`Dockerfile` multi-stage**, **`docker-compose`**, reverse-proxy TLS).
*   **Code Swintel Fil Rouge :** Requête décisionnelle sur le cube en étoile `vue_olap_cube_swintel` :
    ```sql
    SELECT m.quartier, SUM(f.montant_fcfa) AS ca_quartier_fcfa FROM public."Fait_Transactions" f JOIN public."Dim_Magasins" m USING (magasin_key) GROUP BY m.quartier;
    ```
*   **TP 2.8 (4h cron) — L'Entrepôt Analytique OLAP en Étoile & Service Conteneurisé :** Construire le schéma en étoile OLAP, exécuter une agrégation multi-dimensions sous `< 10 ms` et auditer un `Dockerfile` multi-stage sécurisé (`AS builder`, `USER nonroot`, `HEALTHCHECK`).
*   **Ressources Bilingues du Module :** 🇬🇧 **Ralph Kimball** (*The Data Warehouse Toolkit*), **DuckDB Docs** & **Docker Multi-Stage Docs** | 🇫🇷 **INRIA / CNAM** (*Entrepôts de données OLAP*) & **ANSSI** (*Sécurité des conteneurs*).

### 📁 Mini-Projet de Fin de Semestre 2 (Semaines 13 à 16 — Durée : 1 Mois)
*   **Nom du Projet :** L'Optimiseur de Soute OLAP/OLTP Conteneurisé et Tableau de Bord Décisionnel du Marché.
*   **Mission (En Binômes) :** Remplacer tous les `.select('*')` par des projections sélectives, déployer un modèle décisionnel en étoile OLAP couplé à un conteneur Docker multi-stage sécurisé et créer des vues SQL agrégées (efficacité courtiers, délai moyen de clôture, CA cumulé) prouvant une réduction de **75 %** du CPU serveur et un affichage sous **30 ms**.

### 🏁 Bilan d'Étape & Livrables Projet Fil Rouge (Fin du Mois 8)
*   **Livrables Techniques :** Pipeline de nettoyage Unicode NFD opérationnel, indexation B-Tree et projections sélectives déployées, entrepôt en étoile OLAP (`vue_olap_cube_swintel`) et service Docker multi-stage audités.
*   **Passeport de Compétences :** Query Optimization (`EXPLAIN ANALYZE`), Indexation B-Tree, Modélisation Dimensionnelle OLAP (Kimball / DuckDB / Parquet), Conteneurisation Docker, Algorithmique des chaînes formelles & Data Aggregation BI.

### 🎓 Certification Intermédiaire S2 & Passerelle d'Admission Parallèle (Fin du Mois 8 — Semaine 16)
*   **Certificat Délivré :** **Certificat S2 — Data Engineer & Analyste DevOps Junior** (Passeport vérifiable GitHub).
*   **Métiers Exercables Immédiatement :** Data Engineer Junior, BI & Data Analyst, Spécialiste Qualité de Données, Administrateur Systèmes Conteneurisés (Docker).
*   **Passerelle Externe vers le Semestre 3 (Majeures A, B ou C) :** Concours Sciences Dures + validation de l'**Épreuve Pratique de Positionnement S1+S2 (4h cron)** (SQL avancé `EXPLAIN ANALYZE`, OLAP, Docker, Python/TS et Git) + **Sas d'Intégration Swintel (3 jours)**.
