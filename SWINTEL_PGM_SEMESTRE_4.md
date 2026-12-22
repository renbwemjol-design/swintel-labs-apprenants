# 🏛️ PROGRAMME TECHNIQUE : SEMESTRE 4 — MLOPS, SYSTÈMES TEMPS RÉEL & SÉCURITÉ
## Projet Fil Rouge : Écosystème Swintel Automotive Network (Douala, Zone CEMAC)
## Direction Scientifique & CTO : Major RJ (Enseignant-Chercheur en Mathématiques Appliquées)

---

## 🚀 SECTION V : SEMESTRE 4 (Mois 12 à 15 — 16 Semaines) — MLOps, Temps Réel & Durcissement
*Focus : Topologie géospatiale, infrastructure asynchrone stochastique, intégration continue (CI/CD) et durcissement cryptographique des binaires de terrain.*

### 🛠️ Module 4.1 : Traitement Spatial Avancé & Topologie Géospatiale (PostGIS)
*   **Calendrier :** Semaines 1 à 4 (Mois 15)
*   **Programme :**
    *   *Semaines 1-2 :* Géométrie Algorithmique et Calcul Différentiel sur la Sphère Terrestre. Formalisation rigoureuse de la distance géodésique de Haversine sur un ellipsoïde de révolution (système de coordonnées WGS 84). Limites mathématiques des approximations planes à l'échelle d'une métropole comme Douala.
    *   *Semaines 3-4 :* Indexation Spatiale et Structures R-Tree (**GIST PostgreSQL**). Théorie des structures de données géospatiales : subdivision de l'espace par rectangles englobants minimums (*Minimum Bounding Boxes* - MBR). Algorithmique de partitionnement spatial (Arbres R) et implémentation de l'index spatial `GIST` sous l'extension PostGIS.
*   **Code Swintel Fil Rouge :** Composant mathématique de calcul Haversine côté client dans `swintel_radar.dart` à migrer vers le moteur spatial cloud :
    ```dart
    double _calculerDistanceHaversine(double lat1, double lng1, double lat2, double lng2) {
      const double rayonTerre = 6371.0;
      double dLat = (lat2 - lat1) * math.pi / 180.0;
      double dLng = (lng2 - lng1) * math.pi / 180.0;
      double a = math.sin(dLat / 2) * math.sin(dLat / 2) +
          math.cos(lat1 * math.pi / 180.0) * math.cos(lat2 * math.pi / 180.0) *
          math.sin(dLng / 2) * math.sin(dLng / 2);
      double c = 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));
      return rayonTerre * c;
    }
    ```
*   **TP 4.1 (4h cron) — La Mutation Spatiale GIST sous PostGIS (Migration Serveur) :** Supprimer le calcul Haversine itératif du smartphone qui sollicite inutilement le CPU. Activer l'extension PostGIS sur Supabase, convertir les colonnes `lat` et `lng` en un type géométrique natif `GEOMETRY(Point, 4326)` et déployer un index spatial `GIST` garantissant une recherche de proximité dans un rayon de 5 km en moins de 5 ms.
*   **Ressources :** Stanford *CS260: Algorithm Design and Analysis - Computational Geometry* ; MIT OpenCourseWare *Geospatial Data Systems Optimization* ; *PostGIS in Action* (Regina O. Obe - Manning).

### 🛠️ Module 4.2 : Architectures Événementielles, CDC et Réplication Logique
*   **Calendrier :** Semaines 5 à 8 (Mois 15)
*   **Programme :**
    *   *Semaines 5-6 :* Protocoles de Communication Temps Réel (WebSockets & Postgres Realtime). Fonctionnement interne du bus d'événements CDC (*Change Data Capture*) : comment le *Write-Ahead Log* (WAL) de PostgreSQL diffuse les mutations d'états transactionnelles vers les clients connectés.
    *   *Semaines 7-8 :* Optimisation des tuyaux réactifs (*Stream Throttling*). Configuration de filtres de canaux restrictifs côté serveur pour intercepter uniquement les lignes d'autorité métier et économiser la RAM et la bande passante des terminaux de terrain.
*   **Code Swintel Fil Rouge :** Branchement Realtime et écoute des mutations dans `moteur_courtage.dart` :
    ```dart
    _ecouteReponseChannel = _supabase.channel('public:Alertes:Match').onPostgresChanges(
          event: PostgresChangeEvent.update,
          schema: 'public',
          table: 'Alertes',
          callback: (payload) {
            final String statutAlerte = payload.newRecord['statut_alerte'] ?? '';
            if (statutAlerte.startsWith('reponse_')) { ... }
          }
        );
    ```
*   **TP 4.11 (4h cron) — La Sentinelle CDC Ultra-Rapide (Filtres de Canaux) :** Configurer le canal temps réel de manière restrictive côté serveur. Déployer un filtre de réplication logique natif sur Supabase afin que le WebSocket ne pousse au mobile un payload que si la colonne `statut_alerte` passe à l'état `'en_attente'` ou commence strictement par `'reponse_'`, réduisant le trafic réseau de 70 %.
*   **Ressources :** *Designing Data-Intensive Applications* (Martin Kleppmann - Chapitre *Stream Processing*) ; Documentation officielle *PostgreSQL Logical Decoding & Write-Ahead Logging (WAL)*.

### 🛠️ Module 4.3 : Durcissement et Anti-Reverse Engineering de l'APK
*   **Calendrier :** Semaines 9 à 12 (Mois 15)
*   **Programme :**
    *   *Semaines 9-10 :* Théorie de la Décompilation et Analyse Statique de Binaires. Principes du Reverse-Engineering sur l'architecture ARM/Android : fonctionnement des désassembleurs (*jadx*, *apktool*). Analyse des vulnérabilités liées à l'exposition de chaînes en clair (danger du codage en dur des clés d'API et tokens JWT d'infrastructure).
    *   *Semaines 11-12 :* Obscurcissement, Cryptographie Locale et Gestion Cloud des Secrets. Algorithmes de transformation de graphes de flux d'exécution pour l'obfuscation de code (brouillage de symboles et destruction de la lisibilité des arbres syntaxiques abstraits - AST). Isolation absolue des secrets de production via les variables d'environnement (`Supabase Vault` / `Deno Env`).
*   **Code Swintel Fil Rouge :** Zone de vulnérabilité majeure d'exposition de la clé secrète JWT d'accès au cloud dans `main.dart` :
    ```dart
    // 🚨 ZONE DE VULNÉRABILITÉ MAJEURE DANS main.dart (À AUDITER ET SÉCURISER)
    await Supabase.initialize(
      url: 'https://supabase.co',
      anonKey: '', 
    );
    ```
*   **TP 4.2 (4h cron) — Le Sabrage des Hackers et Durcissement Gradle :** L'étudiant décompile sa propre APK brute générée sous IDX à l'aide d'un outil d'analyse statique pour y lire sa clé secrète. Il configure ensuite la fonderie de build Gradle sous Google IDX pour injecter l'obfuscation agressive et le masquage de symboles (`flutter build apk --release --obfuscate --split-debug-info=build/app/outputs/symbols`). Il re-décompile le binaire final pour valider l'invisibilité des secrets.
*   **TP 4.10 (4h cron) — Le Parachutage Zéro-Cache Automatisation CI/CD :** Écrire un script bash complet d'automatisation sous IDX. Le script nettoie le projet, compile l'APK durcie, l'empaquette de force dans l'archive compressée `swintel.tar.gz` via l'utilitaire natif `tar -czvf` et la parachute en ligne droite sur Surge (`surge . rb-swintel.surge.sh`) sans aucune action manuelle.
*   **Ressources :** *OWASP Mobile Application Security Verification Standard (MASVS)* ; Carnegie Mellon University *18-730: Introduction to Computer Security* ; Guide officiel Flutter (*Obfuscate Dart code*).

### 📁 Mini-Projet Final d'Intégration Systèmes (Semaines 13 à 16 — Mois 15 — Durée : 1 Mois)
*   **Nom du Projet :** L'Écosystème de Courtage Éphémère, Synchrone, Géosécurisé et Durci.
*   **Mission (En Binômes) :** Assembler l'infrastructure finale complète. Le projet intègre un mécanisme de fermeture synchrone et distribué via les WebSockets (si un vendeur prend un deal, les écrans flash des autres vendeurs de Douala se ferment automatiquement). Il implémente un algorithme de tri spatial basé sur un partitionnement de Voronoi (PostGIS) et injecte un pipeline CI/CD automatisé produisant un binaire Android totalement obfusqué et résistant au Reverse-Engineering. L'écosystème doit passer avec succès un test de charge simulant 1 000 connexions concurrentes de gérants avec une latence d'ingestion IA $< 1.5\text{s}$.

### 🏁 Évaluation de Sortie & Diplôme de Fin de Cursus (Fin du Mois 16)
*   **Livrable Final :** Soutenance collective du Projet Fil Rouge Swintel devant un jury d'Ingénieurs Cloud et d'Enseignants-Chercheurs. Les étudiants sont interrogés individuellement sur l'architecture globale, la rigueur mathématique des choix algorithmiques et la sécurité de l'infrastructure informatique.
*   **Passeport de Compétences :** Topologie Géospatiale PostGIS (R-Tree/GIST), Change Data Capture (CDC WebSockets), Stream Throttling, Obfuscation de Binaires (AST Obscuration), Android App Hardening, Automatisation CI/CD (DevOps / Bash scripting), High Load Architecture Optimization.
*   **Métiers Praticables :** MLOps Engineer, Data Engineer Lead, Cryptographic & DevOps Engineer, Cloud Architect, Systems & Realtime Engineer.

---

### 🛠️ Module 4.4 : Gouvernance CI/CD GitHub Actions, Pull Requests & ADR (Semaines 7 à 8 — Mois 14)
* **Programme :** Automatisation YAML **GitHub Actions** (lint, tests unitaires, audit sécurité bloquant, build zéro-cache `tar -czvf swintel.tar.gz` + empreinte `sha256sum`), revue de code par *Pull Requests* croisées et rédaction d'**ADR (*Architecture Decision Records*)**.
* **TP 4.12 (4h cron) — Le Gardien CI/CD GitHub Actions & Gouvernance ADR :** Valider un workflow YAML multi-étapes bloquant tout déploiement en cas d'échec de test ou de fuite de secret, et publier l'ADR officiel justifiant PostGIS `GIST` + `HNSW`.

### 🏆 Mini-Projet Final Inter-Majeures & Diplôme de Fin de Cursus (Semaines 9 à 16 — Mois 15–16)
* **Escouades Pluridisciplinaires (3 Apprenants : 1 Maj. A [AI] + 1 Maj. B [Big Data/Cloud] + 1 Maj. C [Cybersécurité]) :** Assemblage bout en bout de **Swintel Automotive Network** validé sous **test de charge de 1 000 connexions concurrentes** (`Voronoï/GIST < 5 ms`, `CDC < 250 ms`, `Agent MCP/RAGAS < 1.5 s`, `APK obfusquée 100 % OWASP`, `GitHub Actions + Terraform`).
* **🎓 Diplôme Final SWINTEL Academy (Bac+5 Équivalent Professionnel — Fin Mois 16) :** *Maj. A :* **AI & Context Engineer Lead** • *Maj. B :* **Cloud & Big Data Architect** • *Maj. C :* **Cybersecurity & DevSecOps Engineer**.
