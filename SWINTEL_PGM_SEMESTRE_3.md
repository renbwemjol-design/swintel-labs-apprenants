# 🏛️ PROGRAMME TECHNIQUE : DÉPARTEMENT "DATA, IA, CLOUD & CYBERSÉCURITÉ"
## Projet Fil Rouge : Écosystème Swintel Automotive Network (Douala, Zone CEMAC)
## Direction Scientifique & CTO : Major RJ (Enseignant-Chercheur en Mathématiques Appliquées)

---

## 🦾 SECTION IV : SEMESTRE 3 (Mois 9 à 12 — 16 Semaines — Spécialisation 1/2 : Les 3 Majeures)
*Focus : Ouverture de la boîte noire technologique selon la Majeure choisie (Majeure A : AI & Context Engineering | Majeure B : Big Data & Cloud Architecture | Majeure C : Cybersécurité & DevSecOps — 12 semaines de modules/TP + 4 semaines de Mini-Projet S3).*

### 🛠️ Module 3.1 : Context Engineering & Few-Shot Prompting (Majeure A — AI & Context)
*   **Calendrier :** Semaines 1 à 2 (Mois 9)
*   **Programme :** Architecture Whisper-1, attention croisée, réduction du WER ($< 2\%$) par invites système (*Few-Shot Prompting*) et conditionnement $P(Y_t \vert Y_{<t}, X)$ sur le jargon automobile de Douala.
*   **Code Swintel Fil Rouge :** Invite d'ancrage dans `supabase/functions/whisper-transcribe/index.ts` :
    ```typescript
    openAiFormData.append('prompt', 'Ici Camp Yabassi. Extrais la marque et la pièce auto : Toyota, Nissan, Mercedes, Amortisseur, Cardan, Crémaillère.')
    ```
*   **TP 3.1 (4h cron) — L'Ancre de Contexte du Jargon de Camp Yabassi :** Traduire les expressions vernaculaires (*« Toyo »*, *« l'amorto »*) en entités strictes avec un WER $< 2\%$.
*   **Ressources Bilingues du Module :** 🇬🇧 **Stanford CS224U** & **OpenAI Speech-to-Text Docs** | 🇫🇷 **INRIA** (*Modèles acoustiques et conditionnement contextuel*).

### 🛠️ Module 3.2 : Développement Serverless & Edge Computing (Majeure A — AI & Context)
*   **Calendrier :** Semaines 3 à 4 (Mois 9)
*   **Programme :** Runtime Deno & *V8 Sandboxing*, résolution URL, streaming mémoire `req.formData()` et validation périphérique CORS.
*   **Code Swintel Fil Rouge :** Intercepteur CORS et flux multipart dans `index.ts` :
    ```typescript
    if (req.method === 'OPTIONS') { return new Response('ok', { headers: corsHeaders }) }
    ```
*   **TP 3.2 (4h cron) — Le Proxy Multi-Tenant et Intercepteur CORS Deno :** Rejeter toute requête externe non signée par la flotte Swintel en moins de 2 ms.
*   **Ressources Bilingues du Module :** 🇬🇧 **MIT Distributed Systems** & **Deno Manual** | 🇫🇷 **Télécom Paris** (*Architectures Serverless et Edge Computing*).

### 🛠️ Module 3.3 : NLP & Classification Sémantique Floue (Majeure A — AI & Context)
*   **Calendrier :** Semaines 5 à 6 (Mois 10)
*   **Programme :** Reconnaissance d'Entités Nommées (NER), tokenisation, distance de Jaro-Winkler et distance d'édition de Levenshtein dans un espace métrique discret.
*   **Code Swintel Fil Rouge :** Correction orthographique par distance de Levenshtein dans `whisper-transcribe/index.ts` :
    ```typescript
    const dist = levenshtein(motTranscrit.toLowerCase(), "cremaillere");
    ```
*   **TP 3.3 (4h cron) — Le Traducteur de Jargon et Classificateur Sémantique Flou :** Corriger *« cremaier »* ou *« amotiseur »* en moins de 10 ms via Levenshtein natif TypeScript.
*   **Ressources Bilingues du Module :** 🇬🇧 **Stanford CS276** & **CMU NLP** | 🇫🇷 **CNAM / INRIA** (*Traitement automatique des langues et métriques de chaînes*).

### 🛠️ Module 3.4 : Réseaux de Neurones, Optimisation SQL & Indexation Vectorielle (Majeure A — AI & Context)
*   **Calendrier :** Semaines 7 à 9 (Mois 10–11)
*   **Programme :** Algèbre multilinéaire, similarité cosinus, rétropropagation (*Chain Rule*), Transformers ($Q, K, V$), élimination du $N+1$ Query et persistance vectorielle `pgvector` + graphe **HNSW**.
*   **Code Swintel Fil Rouge :** Recherche vectorielle cosinus `<=>` via RPC `match_pieces_swintel` :
    ```sql
    SELECT piece, 1 - (embedding <=> query_embedding) AS similarity FROM public."CataloguePieces" ORDER BY embedding <=> query_embedding LIMIT 5;
    ```
*   **TP 3.4, TP 3.14 & TP 3.15 (4h cron chacun) :** Perceptron matriciel en NumPy pur (*Gradient Checking* $< 10^{-6}$), Vue Cloud agrégée `vue_fiabilite_magasins` (`< 2 ms`) et Soute Vectorielle `pgvector` + `HNSW` (`< 15 ms`).
*   **Ressources Bilingues du Module :** 🇬🇧 **Stanford CS231n**, **Goodfellow** (*Deep Learning*) & **Malkov/Yashunin** (*HNSW*) | 🇫🇷 **Collège de France** (*Apprentissage profond et espaces vectoriels*).

### 🛠️ Module 3.5 : LLMs Structurés, Tool Calling / MCP & Évaluation RAGAS (Majeure A — AI & Context)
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
