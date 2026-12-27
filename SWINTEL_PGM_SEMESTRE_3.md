# 🏛️ PROGRAMME TECHNIQUE : DÉPARTEMENT "DATA, IA, CLOUD & CYBERSÉCURITÉ"
## Projet Fil Rouge : Écosystème Swintel Automotive Network (Douala, Zone CEMAC)
## Direction Scientifique & CTO : Major RJ (Enseignant-Chercheur en Mathématiques Appliquées)

---

## 🦾 SECTION IV : SEMESTRE 3 (Mois 9 à 12 — 16 Semaines — Spécialisation 1/2 : Les 3 Majeures)
*Focus : Ouverture de la boîte noire technologique selon la Majeure choisie (Majeure A : AI & Context Engineering | Majeure B : Big Data & Cloud Architecture | Majeure C : Cybersécurité & DevSecOps — 12 semaines de modules/TP + 4 semaines de Mini-Projet S3).*

### 🛠️ Module 3.1 A : Context Engineering & Few-Shot Prompting (Majeure A — AI & Context)
*   **Calendrier :** Semaines 1 à 2 (Mois 9)
*   **Programme :** Architecture Whisper-1, attention croisée, réduction du WER ($< 2\%$) par invites système (*Few-Shot Prompting*) et conditionnement $P(Y_t \vert Y_{<t}, X)$ sur le jargon automobile de Douala.
*   **Code Swintel Fil Rouge :** Invite d'ancrage dans `supabase/functions/whisper-transcribe/index.ts` :
    ```typescript
    openAiFormData.append('prompt', 'Ici Camp Yabassi. Extrais la marque et la pièce auto : Toyota, Nissan, Mercedes, Amortisseur, Cardan, Crémaillère.')
    ```
*   **TP 3.1 (4h cron) — L'Ancre de Contexte du Jargon de Camp Yabassi :** Traduire les expressions vernaculaires (*« Toyo »*, *« l'amorto »*) en entités strictes avec un WER $< 2\%$.
*   **Ressources Bilingues du Module :** 🇬🇧 **Stanford CS224U** & **OpenAI Speech-to-Text Docs** | 🇫🇷 **INRIA** (*Modèles acoustiques et conditionnement contextuel*).

### 🛠️ Module 3.2 A : Développement Serverless & Edge Computing (Majeure A — AI & Context)
*   **Calendrier :** Semaines 3 à 4 (Mois 9)
*   **Programme :** Runtime Deno & *V8 Sandboxing*, résolution URL, streaming mémoire `req.formData()` et validation périphérique CORS.
*   **Code Swintel Fil Rouge :** Intercepteur CORS et flux multipart dans `index.ts` :
    ```typescript
    if (req.method === 'OPTIONS') { return new Response('ok', { headers: corsHeaders }) }
    ```
*   **TP 3.2 (4h cron) — Le Proxy Multi-Tenant et Intercepteur CORS Deno :** Rejeter toute requête externe non signée par la flotte Swintel en moins de 2 ms.
*   **Ressources Bilingues du Module :** 🇬🇧 **MIT Distributed Systems** & **Deno Manual** | 🇫🇷 **Télécom Paris** (*Architectures Serverless et Edge Computing*).

### 🛠️ Module 3.3 A : NLP & Classification Sémantique Floue (Majeure A — AI & Context)
*   **Calendrier :** Semaines 5 à 6 (Mois 10)
*   **Programme :** Reconnaissance d'Entités Nommées (NER), tokenisation, distance de Jaro-Winkler et distance d'édition de Levenshtein dans un espace métrique discret.
*   **Code Swintel Fil Rouge :** Correction orthographique par distance de Levenshtein dans `whisper-transcribe/index.ts` :
    ```typescript
    const dist = levenshtein(motTranscrit.toLowerCase(), "cremaillere");
    ```
*   **TP 3.3 (4h cron) — Le Traducteur de Jargon et Classificateur Sémantique Flou :** Corriger *« cremaier »* ou *« amotiseur »* en moins de 10 ms via Levenshtein natif TypeScript.
*   **Ressources Bilingues du Module :** 🇬🇧 **Stanford CS276** & **CMU NLP** | 🇫🇷 **CNAM / INRIA** (*Traitement automatique des langues et métriques de chaînes*).

### 🛠️ Module 3.4 A : Réseaux de Neurones, Optimisation SQL & Indexation Vectorielle (Majeure A — AI & Context)
*   **Calendrier :** Semaines 7 à 9 (Mois 10–11)
*   **Programme :** Algèbre multilinéaire, similarité cosinus, rétropropagation (*Chain Rule*), Transformers ($Q, K, V$), élimination du $N+1$ Query et persistance vectorielle `pgvector` + graphe **HNSW**.
*   **Code Swintel Fil Rouge :** Recherche vectorielle cosinus `<=>` via RPC `match_pieces_swintel` :
    ```sql
    SELECT piece, 1 - (embedding <=> query_embedding) AS similarity FROM public."CataloguePieces" ORDER BY embedding <=> query_embedding LIMIT 5;
    ```
*   **TP 3.4, TP 3.14 & TP 3.15 (4h cron chacun) :** Perceptron matriciel en NumPy pur (*Gradient Checking* $< 10^{-6}$), Vue Cloud agrégée `vue_fiabilite_magasins` (`< 2 ms`) et Soute Vectorielle `pgvector` + `HNSW` (`< 15 ms`).
*   **Ressources Bilingues du Module :** 🇬🇧 **Stanford CS231n**, **Goodfellow** (*Deep Learning*) & **Malkov/Yashunin** (*HNSW*) | 🇫🇷 **Collège de France** (*Apprentissage profond et espaces vectoriels*).

### 🛠️ Module 3.5 A : LLMs Structurés, Tool Calling / MCP & Évaluation RAGAS (Majeure A — AI & Context)
*   **Calendrier :** Semaines 10 à 12 (Mois 11)
*   **Programme :** Validation stricte JSON Schema / Zod / Pydantic, appels déterministes d'outils métier via **Model Context Protocol (MCP)**, garde-fous anti-injection de prompt, évaluation quantitative **RAGAS** (*Faithfulness* $\ge 0.85$, *Answer Relevance* $\ge 0.80$) et FinOps tokens.
*   **Code Swintel Fil Rouge :** Contrôle de schéma MCP et verdict anti-hallucination dans `agent_mcp_swintel.ts` :
    ```typescript
    const verdict = ragas.faithfulness >= 0.85 && ragas.answer_relevance >= 0.80 ? "CERTIFIE_SANS_HALLUCINATION" : "REJETE_HALLUCINATION";
    ```
*   **TP 3.16 (4h cron) — L'Orchestrateur MCP Structuré & Sentinelle Anti-Hallucination :** Valider un appel MCP `chercher_piece_swintel` et auditer les scores RAGAS dans `public."AuditMcpRagas"`.
*   **Ressources Bilingues du Module :** 🇬🇧 **MCP Specification**, **RAGAS Docs** & **JSON Schema** | 🇫🇷 **INRIA** (*Fiabilité des LLMs*) & **ANSSI** (*Sécurité de l'IA générative*).

### 🛠️ Module 3.6 : Pipelines Distribués, Infrastructure-as-Code & Observabilité (Majeure B — Big Data & Cloud)
*   **Calendrier :** Semaines 1 à 12 (Mois 9–11)
*   **Programme :** Orchestration de graphes de dépendances (**DAGs Airflow / Dagster**), gestion des reprises (*backfills*), **Infrastructure-as-Code (Terraform / OpenTofu : VPC, sous-réseaux, IAM moindre privilège, stockage objet S3)**, observabilité (**OpenTelemetry + Prometheus/Grafana**) et gouvernance **FinOps Cloud**.
*   **Code Swintel Fil Rouge :** Contrôle de budget FinOps et de latence `p99` dans l'audit d'infrastructure `AuditIacOtel` :
    ```typescript
    const finopsOk = latenceP99 < 150 && coutMensuelUsd <= 50;
    ```
*   **TP 3.17 (4h cron) — Le Provisionneur IaC Terraform & Sentinelle OpenTelemetry :** Valider un plan Terraform déclarant `4` ressources (`vpc`, `subnet`, `iam_role`, `s3_bucket`), contrôler `p99 < 150 ms` et le plafond FinOps, et journaliser dans `public."AuditIacOtel"`.
*   **Ressources Bilingues du Module :** 🇬🇧 **HashiCorp Terraform Docs**, **OpenTelemetry Specification** & **CNCF FinOps** | 🇫🇷 **INRIA** (*Systèmes distribués et observabilité*).

### 🛠️ Module 3.7 : Cryptographie Appliquée, Pentest API & Détection SOC/SIEM (Majeure C — Cybersécurité & DevSecOps)
*   **Calendrier :** Semaines 1 à 12 (Mois 9–11)
*   **Programme :** Coffre-fort cryptographique (**Supabase Vault `pgsodium`**, chiffrement authentifié **AEAD `XChaCha20-Poly1305` / `AES-256-GCM`**), sécurité offensive et défensive API/Web (**OWASP Top 10 API**, exploitation/remédiation IDOR, attaques JWT `alg:none`, injections SQL) et corrélation d'alertes **SOC / SIEM**.
*   **Code Swintel Fil Rouge :** Chiffrement authentifié AEAD et filtrage des tentatives d'intrusion dans `AuditCyberSoc` :
    ```typescript
    const cipher = await crypto.subtle.encrypt({ name: "AES-GCM", iv }, key, data);
    ```
*   **TP 3.18 (4h cron) — Le Coffre-Fort AEAD & Sentinelle Anti-Intrusion API (SOC) :** Chiffrer un secret marchand par AEAD 256 bits, bloquer `3` attaques API (IDOR, JWT `alg:none`, SQLi) dans les logs SIEM et journaliser dans `public."AuditCyberSoc"`.
*   **Ressources Bilingues du Module :** 🇬�� **OWASP API Security Top 10** & **WebCrypto / libsodium Docs** | 🇫🇷 **ANSSI** (*Bonnes pratiques cryptographiques et détection d'intrusion*).

### 📁 Mini-Projet de Fin de Semestre 3 (Semaines 13 à 16 — Mois 12 — Durée : 1 Mois)
*   **Nom du Projet :** Brique Avancée de Spécialisation (*Maj. A :* Engin Sémantique `pgvector`/HNSW + MCP/RAGAS `< 15 ms` | *Maj. B :* Architecture Cloud Terraform + Observabilité OpenTelemetry | *Maj. C :* Audit Red-Team & Bouclier Cryptographique AEAD/SOC).
*   **Mission (En Binômes par Majeure) :** Livrer et valider sous banc d'essai la brique métier propre à sa Majeure avant assemblage inter-majeures au Semestre 4.

### 🏁 Bilan d'Étape & Livrables Projet Fil Rouge (Fin du Mois 12)
*   **Livrables Techniques :** *Maj. A :* Edge Functions Whisper/Levenshtein + `pgvector`/HNSW + évaluateur RAGAS | *Maj. B :* Infrastructure Terraform reproductible + métriques OpenTelemetry | *Maj. C :* Coffre AEAD + remédiation OWASP API `100 %` + règles SIEM.
*   **Passeport de Compétences :** AI & Context Engineering (MCP/RAGAS/HNSW), Big Data & Cloud IaC (Terraform/OpenTelemetry/FinOps), Cybersécurité Offensive & Défensive (AEAD/OWASP/SOC).

### 🎓 Certification Intermédiaire S3 (Fin du Mois 12 — Semaine 16)
*   **Certificat Délivré :** **Certificat S3 — Spécialiste Technique Certifié (Majeure A, B ou C)**.
*   **Métiers Exercables Immédiatement :** *Maj. A :* Context & Prompt Engineer, AI Application Developer • *Maj. B :* Big Data Engineer, Cloud Infrastructure Engineer • *Maj. C :* Pentester Junior (Mobile & API), Analyste SOC / Ingénieur DevSecOps.

### 🛠️ Module 3.3 B : Streaming Distribué & Réplication Logique WAL (Majeure B — Big Data & Cloud)
*   **Calendrier :** Semaines 5 à 6 (Mois 10)
*   **Programme :** Architecture des journaux transactionnels (*Write-Ahead Log — WAL*), décodage logique `pgoutput`, bus événementiels temps réel (**Kafka / Redpanda / Supabase Realtime CDC**), garanties *At-Least-Once* et idempotence distribuée.
*   **Code Swintel Fil Rouge :** Filtrage serveur de réplication logique sur les mutations critiques d'alertes :
    ```sql
    ALTER PUBLICATION supabase_realtime ADD TABLE public."Alertes";
    ```
*   **TP 3.3 B (4h cron) — Le Bus Événementiel CDC Haute Fréquence :** Déployer un consommateur CDC idempotent filtrant uniquement les transitions d'état critiques (`en_attente` / `reponse_*`) avec $\ge 70\%$ d'économie réseau.
*   **Ressources Bilingues du Module :** 🇬🇧 **Martin Kleppmann** (*DDIA — Stream Processing & WAL*) & **PostgreSQL Logical Decoding Docs** | 🇫🇷 **INRIA** (*Systèmes événementiels et réplication distribuée*).

### 🛠️ Module 3.4 B : Infrastructure-as-Code & Réseaux Cloud Sécurisés (Majeure B — Big Data & Cloud)
*   **Calendrier :** Semaines 7 à 9 (Mois 10–11)
*   **Programme :** Provisionnement déclaratif (**Terraform / OpenTofu**), gestion d'état distribué (*Remote State*), isolement réseau (**VPC, sous-réseaux publics/privés, passerelles NAT**), politiques **IAM moindre privilège** et stockage objet S3.
*   **Code Swintel Fil Rouge :** Déclaration Terraform des ressources réseau et stockage Swintel :
    ```hcl
    resource "aws_vpc" "swintel" { cidr_block = "10.237.0.0/16" }
    ```
*   **TP 3.4 B (4h cron) — Le Provisionneur IaC Terraform :** Valider un plan Terraform déclarant `4` ressources (`vpc`, `subnet`, `iam_role`, `s3_bucket`) et journaliser l'audit dans `public."AuditIacOtel"`.
*   **Ressources Bilingues du Module :** 🇬🇧 **HashiCorp Terraform Docs** & **AWS Well-Architected Framework** | 🇫🇷 **ANSSI** (*Architecture sécurisée des infrastructures Cloud*).

### 🛠️ Module 3.5 B : Observabilité Distribuée & Gouvernance FinOps Cloud (Majeure B — Big Data & Cloud)
*   **Calendrier :** Semaines 10 à 12 (Mois 11)
*   **Programme :** Les 3 piliers de l'observabilité (**Logs structurés JSON, Métriques Prometheus/Grafana, Traces distribuées OpenTelemetry**), calcul des SLA/SLO (`p95`, `p99`) et gouvernance **FinOps Cloud** (plafonds budgétaires et alertes de dérive).
*   **Code Swintel Fil Rouge :** Contrôle de latence `p99` et de plafond FinOps dans `AuditIacOtel` :
    ```typescript
    const finopsOk = latenceP99 < 150 && coutMensuelUsd <= 50;
    ```
*   **TP 3.17 (4h cron) — La Sentinelle OpenTelemetry & FinOps Cloud :** Auditer la latence `p99 < 150 ms` (`84.5 ms`) et le budget mensuel (`<= 50 USD`) dans `public."AuditIacOtel"`.
*   **Ressources Bilingues du Module :** 🇬🇧 **OpenTelemetry Specification** & **FinOps Foundation** | 🇫🇷 **INRIA** (*Métrologie et observabilité des systèmes distribués*).

### 🛠️ Module 3.1 C : Cryptographie Appliquée & Coffres-Forts de Secrets (Majeure C — Cybersécurité & DevSecOps)
*   **Calendrier :** Semaines 1 à 2 (Mois 9)
*   **Programme :** Primitives cryptographiques modernes (fonctions de hachage `SHA-256`/`Argon2id`, chiffrement authentifié **AEAD `XChaCha20-Poly1305` / `AES-256-GCM`**), gestion des clés (**KMS / Supabase Vault `pgsodium`**) et PKI / certificats TLS.
*   **Code Swintel Fil Rouge :** Chiffrement authentifié AEAD d'un secret marchand Swintel :
    ```typescript
    const cipher = await crypto.subtle.encrypt({ name: "AES-GCM", iv }, key, data);
    ```
*   **TP 3.1 C (4h cron) — Le Coffre-Fort Cryptographique AEAD :** Chiffrer un secret marchand par AEAD 256 bits avec vecteur d'initialisation aléatoire unique et vérifier l'intégrité du tag d'authentification.
*   **Ressources Bilingues du Module :** 🇬🇧 **Dan Boneh** (*Stanford CS255 Cryptography*) & **libsodium Docs** | 🇫🇷 **ANSSI** (*Guide des mécanismes cryptographiques*).

### 🛠️ Module 3.2 C : Sécurité Offensive & Pentest Web / API (Majeure C — Cybersécurité & DevSecOps)
*   **Calendrier :** Semaines 3 à 4 (Mois 9)
*   **Programme :** Méthodologie d'audit **OWASP Top 10 API**, exploitation et remédiation des failles d'autorisation (**IDOR / BOLA**), attaques sur jetons **JWT (`alg:none`, brute-force HMAC)**, injections SQL/NoSQL et fuzzing d'endpoints REST.
*   **Code Swintel Fil Rouge :** Filtrage des requêtes malveillantes sur l'API Swintel :
    ```typescript
    const bloquees = logsApi.filter((l) => l.includes("_403") || l.includes("_401")).length;
    ```
*   **TP 3.2 C (4h cron) — Le Sabrage des Failles API & JWT :** Identifier et bloquer `3` vecteurs d'attaque (IDOR, JWT `alg:none`, injection SQL) sur l'API de courtage.
*   **Ressources Bilingues du Module :** 🇬🇧 **OWASP API Security Top 10** & **PortSwigger Web Security Academy** | 🇫🇷 **ANSSI** (*Sécurisation des interfaces de programmation API*).

### 🛠️ Module 3.3 C : Reverse-Engineering Binaire ARM/Android & Obfuscation (Majeure C — Cybersécurité & DevSecOps)
*   **Calendrier :** Semaines 5 à 6 (Mois 10)
*   **Programme :** Décompilation statique (`jadx`, `apktool`, `readelf`), inspection des segments `.rodata` de `libapp.so`, obfuscation d'arbres syntaxiques abstraits (**AST / R8 `minifyEnabled`**), *Certificate Pinning* et détection d'environnements rootés/émulés.
*   **Code Swintel Fil Rouge :** Compilation durcie sans secrets en clair dans le binaire APK :
    ```bash
    flutter build apk --release --obfuscate --split-debug-info=build/app/outputs/symbols
    ```
*   **TP 3.3 C (4h cron) — L'Autopsie Binaire APK & Blindage R8 :** Extraire les chaînes d'un binaire brut, activer l'obfuscation Dart/R8 et prouver l'invisibilité des clés.
*   **Ressources Bilingues du Module :** 🇬🇧 **OWASP MASVS** & **Android Security Internals** | 🇫🇷 **ANSSI** (*Durcissement des applications mobiles Android*).

### 🛠️ Module 3.4 C : Durcissement Systèmes Linux, Conteneurs & Réseaux (Majeure C — Cybersécurité & DevSecOps)
*   **Calendrier :** Semaines 7 à 9 (Mois 10–11)
*   **Programme :** Durcissement noyau Linux (`sysctl`, profils **AppArmor / SELinux**), sécurité des conteneurs Docker (*rootless*, images *distroless*, scan de vulnérabilités CVE **Trivy**), pare-feux réseau et segmentation DMZ.
*   **Code Swintel Fil Rouge :** Conteneur durci non-root sans shell interactif :
    ```dockerfile
    FROM gcr.io/distroless/cc
    USER nonroot
    ```
*   **TP 3.4 C (4h cron) — La Forteresse Linux & Conteneur Distroless :** Auditer une image Docker avec Trivy et éliminer toutes les CVE critiques en basculant vers une image *distroless* non-root.
*   **Ressources Bilingues du Module :** 🇬🇧 **CIS Benchmarks (Linux & Docker)** & **Aqua Security Trivy Docs** | 🇫🇷 **ANSSI** (*Recommandations de configuration d'un système GNU/Linux*).

### 🛠️ Module 3.5 C : Détection d'Intrusion SOC / SIEM & Réponse à Incident (Majeure C — Cybersécurité & DevSecOps)
*   **Calendrier :** Semaines 10 à 12 (Mois 11)
*   **Programme :** Architecture **SOC (*Security Operations Center*)**, ingestion centralisée des journaux, écriture de règles de corrélation **SIEM / Sigma**, détection d'anomalies comportementales et confinement automatisé d'incident.
*   **Code Swintel Fil Rouge :** Journalisation des alertes de sécurité dans `public."AuditCyberSoc"` :
    ```typescript
    await fetch(`${SUPABASE_URL}/rest/v1/AuditCyberSoc`, { method: "POST", body: JSON.stringify({ alerte_siem_statut: "BOUCLIER_ACTIF" }) });
    ```
*   **TP 3.18 (4h cron) — La Sentinelle SOC / SIEM & Coffre AEAD :** Corréler un flux de logs API, déclencher l'alerte `BOUCLIER_ACTIF` et journaliser le bilan cryptographique dans `public."AuditCyberSoc"`.
*   **Ressources Bilingues du Module :** 🇬🇧 **MITRE ATT&CK Framework** & **Sigma Rules Specification** | 🇫🇷 **ANSSI** (*Guide d'organisation de la détection et réponse aux incidents*).

### 📁 Mini-Projet de Fin de Semestre 3 (Semaines 13 à 16 — Mois 12 — Durée : 1 Mois)
*   **Nom du Projet :** Brique Avancée de Spécialisation (*Maj. A :* Engin Sémantique `pgvector`/HNSW + MCP/RAGAS `< 15 ms` | *Maj. B :* Architecture Cloud Terraform + Observabilité OpenTelemetry | *Maj. C :* Audit Red-Team & Bouclier Cryptographique AEAD/SOC).
*   **Mission (En Binômes par Majeure) :** Livrer et valider sous banc d'essai la brique métier propre à sa Majeure avant assemblage inter-majeures au Semestre 4.

### 🏁 Bilan d'Étape & Livrables Projet Fil Rouge (Fin du Mois 12)
*   **Livrables Techniques :** *Maj. A :* Edge Functions Whisper/Levenshtein + `pgvector`/HNSW + évaluateur RAGAS | *Maj. B :* Pipelines DAG/CDC + Infrastructure Terraform + métriques OpenTelemetry | *Maj. C :* Coffre AEAD + remédiation OWASP API `100 %` + règles SIEM.
*   **Passeport de Compétences :** AI & Context Engineering (`3.1 A–3.5 A`), Big Data & Cloud Architecture (`3.1 B–3.5 B`), Cybersécurité & DevSecOps (`3.1 C–3.5 C`).

### 🎓 Certification Intermédiaire S3 (Fin du Mois 12 — Semaine 16)
*   **Certificat Délivré :** **Certificat S3 — Spécialiste Technique Certifié (Majeure A, B ou C)**.
*   **Métiers Exercables Immédiatement :** *Maj. A :* Context & Prompt Engineer, AI Application Developer • *Maj. B :* Big Data Engineer, Cloud Infrastructure Engineer • *Maj. C :* Pentester Junior (Mobile & API), Analyste SOC / Ingénieur DevSecOps.
