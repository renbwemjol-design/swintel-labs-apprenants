# 🏛️ PROGRAMME TECHNIQUE : DÉPARTEMENT "DATA, IA, CLOUD & CYBERSÉCURITÉ"
## Projet Fil Rouge : Écosystème Swintel Automotive Network (Douala, Zone CEMAC)
## Direction Scientifique & CTO : Major RJ (Enseignant-Chercheur en Mathématiques Appliquées)

---

## 🚀 SECTION V : SEMESTRE 4 (Mois 13 à 16 — 16 Semaines — Spécialisation 2/2 & Synthèse Finale) — Haute Charge, Temps Réel, Sécurité & CI/CD
*Focus : Industrialisation haute disponibilité, gouvernance CI/CD et assemblage inter-majeures de l'écosystème Swintel sous charge de 1 000 connexions concurrentes (8 semaines de modules/TP + 8 semaines de Mini-Projet Final Inter-Majeures & Jury CTO).*

### ��️ Module 4.1 : Traitement Spatial Avancé & Topologie Géospatiale (PostGIS)
*   **Calendrier :** Semaines 1 à 2 (Mois 13)
*   **Programme :** Géodésie WGS 84, projection sphéroïdale `GEOGRAPHY(Point, 4326)`, indexation spatiale R-Tree **`GIST`** ($\mathcal{O}(\log N)$), partitionnement de **Voronoï** et encapsulation RPC (`filtrer_magasins_rayon_5km`).
*   **Code Swintel Fil Rouge :** Filtrage spatial indexé dans `swintel_radar.dart` et PostgreSQL :
    ```sql
    CREATE INDEX idx_magasins_geog_gist ON public."Magasins" USING GIST (geog);
    ```
*   **TP 4.1 (4h cron) — La Mutation Spatiale GIST PostGIS :** Migrer la boucle Haversine client vers un index `GIST` serveur et démontrer un routage géospatial sous `5 ms`.
*   **Ressources Bilingues du Module :** 🇬🇧 **PostGIS Official Docs** & **Guttman (1984)** (*R-Trees*) | 🇫🇷 **IGN / INRIA** (*Systèmes d'information géographique et indexation spatiale*).

### 🛠️ Module 4.2 : Architectures Événementielles, CDC et Réplication Logique
*   **Calendrier :** Semaines 3 à 4 (Mois 13)
*   **Programme :** Décodage logique WAL `pgoutput`, canaux WebSockets filtrés (`supabase_realtime`), fermeture synchrone distribuée (`< 250 ms`), résilience 3G/4G (*Exponential Backoff + Jitter*) et idempotence transactionnelle.
*   **Code Swintel Fil Rouge :** Prise d'affaire atomique conditionnelle dans `moteur_courtage.dart` :
    ```dart
    await _supabase.from('Alertes').update({'statut_alerte': 'reponse_\$nom'}).eq('id', id).eq('statut_alerte', 'en_attente');
    ```
*   **TP 4.11 (4h cron) — La Sentinelle CDC Ultra-Rapide :** Déployer un abonné Realtime filtré réduisant de $\ge 70\%$ le trafic réseau mobile lors des rafales de mutations.
*   **Ressources Bilingues du Module :** 🇬🇧 **Martin Kleppmann** (*DDIA — Event-Driven Systems*) & **Supabase Realtime Docs** | 🇫🇷 **INRIA** (*Consensus et architectures réactives distribuées*).

### 🛠️ Module 4.3 : Durcissement Binaire APK, Anti-Reverse Engineering & Parachutage Zéro-Cache
*   **Calendrier :** Semaines 5 à 6 (Mois 14)
*   **Programme :** Extraction de secrets dans le segment `.rodata` (`jadx`, `apktool`, `readelf`), obfuscation AST/R8 (`--obfuscate --split-debug-info`), externalisation `--dart-define`, conformité **OWASP MASVS** et parachutage zéro-cache (`tar -czvf` + `sha256sum`).
*   **Code Swintel Fil Rouge :** Injection sécurisée des clés d'environnement à la compilation :
    ```bash
    flutter build apk --release --obfuscate --split-debug-info=build/symbols --dart-define=SUPABASE_URL=\$SUPABASE_URL
    ```
*   **TP 4.2 & TP 4.10 (4h cron chacun) — Sabrage des Hackers (`100 % OWASP`) & Parachutage Zéro-Cache :** Purger toute clé codée en dur dans les binaires et automatiser le packaging chiffré par empreinte SHA-256.
*   **Ressources Bilingues du Module :** 🇬🇧 **OWASP MASVS** & **Flutter Obfuscation Docs** | 🇫🇷 **ANSSI** (*Durcissement des applications mobiles*).

### 🛠️ Module 4.4 : Gouvernance CI/CD GitHub Actions, Pull Requests & ADR
*   **Calendrier :** Semaines 7 à 8 (Mois 14)
*   **Programme :** Pipelines YAML **GitHub Actions** (`lint -> unit-tests -> owasp-scan -> package-sha256`), revues de code croisées par *Pull Requests* et rédaction d'**ADR (*Architecture Decision Records*)** chiffrés.
*   **Code Swintel Fil Rouge :** Validation automatique des 4 étapes CI/CD et de la structure ADR dans `AuditCiCdAdr` :
    ```typescript
    const adrOk = adrDoc.includes("## Contexte") && adrDoc.includes("## Decision") && adrDoc.includes("## Consequences");
    ```
*   **TP 4.12 (4h cron) — Le Gardien CI/CD GitHub Actions & Gouvernance ADR :** Auditer un workflow YAML bloquant et publier l'ADR officiel justifiant PostGIS `GIST` + `HNSW`.
*   **Ressources Bilingues du Module :** 🇬🇧 **GitHub Actions Docs** & **Michael Nygard** (*Documenting Architecture Decisions — ADR*) | 🇫🇷 **INRIA / DevOps FR** (*Intégration continue et gouvernance logicielle*).

### 📁 Mini-Projet Final Inter-Majeures (Semaines 9 à 16 — Mois 15–16 — Durée : 2 Mois)
*   **Nom du Projet :** Déploiement Intégral de l'Écosystème **Swintel Automotive Network** sous Haute Charge (`1 000` Connexions).
*   **Mission (Escouades de 3 Apprenants : 1 Maj. A [AI] + 1 Maj. B [Big Data/Cloud] + 1 Maj. C [Cybersécurité/DevSecOps]) :** Assembler, sécuriser et passer au banc de charge l'architecture complète (`Voronoï/GIST < 5 ms`, `CDC < 250 ms` avec $\ge 70\%$ économie trafic, `Agent MCP/RAGAS < 1.5 s`, `APK obfusquée 100 % OWASP`, `Terraform + GitHub Actions CI/CD`).

### 🏁 Évaluation de Sortie, Grille Jury CTO & Diplôme de Fin de Cursus (Fin du Mois 16)
*   **Barème Officiel du Jury CTO (20 Points) :** `8 pts` Socle Collectif Inter-Majeures & Banc de Charge `1 000` connexions + `8 pts` Contribution Technique de Spécialisation (`Maj. A`, `Maj. B` ou `Maj. C`) + `4 pts` Grand Oral Individuel au Tableau.
*   **Diplôme Final SWINTEL Academy (Bac+5 Équivalent Professionnel) :** *Maj. A :* **AI & Context Engineer Lead** • *Maj. B :* **Cloud & Big Data Architect** • *Maj. C :* **Cybersecurity & DevSecOps Engineer**.
