# 🏛️ PROGRAMME TECHNIQUE : SEMESTRE 3 — INGÉNIERIE IA AVANCÉE & INTÉGRATION SÉMANTIQUE
## Projet Fil Rouge : Écosystème Swintel Automotive Network (Douala, Zone CEMAC)
## Direction Scientifique & CTO : Major RJ (Enseignant-Chercheur en Mathématiques Appliquées)

---

## 🦾 SECTION IV : SEMESTRE 3 (Mois 7 à 11 — 21 Semaines) — Ingénierie IA & Sémantique
*Focus : Ouverture complète de la boîte noire de l'I.A. Algèbre linéaire multilinéaire, espaces métriques, prompt/context engineering et calcul tensoriel serverless.*

### 🛠️ Module 3.1 : Context Engineering & Few-Shot Prompting
*   **Calendrier :** Semaines 1 à 4 (Mois 7)
*   **Programme :**
    *   *Semaines 1-2 :* Architecture des Modèles de Transcription Cognitifs (Whisper-1). Fonctionnement des architectures d'attention croisée et mécanismes d'échantillonnage audio. Impact mathématique des invites système (*System Prompts*) sur la réduction du taux d'erreur de transcription (*Word Error Rate* - WER).
    *   *Semaines 3-4 :* Structuration de Directives Métier Strictes (*Few-Shot Prompting*). Techniques d'injection de lexiques industriels et jargons locaux dans la mémoire contextuelle du modèle. Modification de la distribution de probabilité jointe $P(Y_t \vert Y_{<t}, X)$ via le conditionnement contextuel.
*   **Code Swintel Fil Rouge :** Invite d'ancrage contextuel et de guidage sémantique dans l'Edge Function `supabase/functions/whisper-transcribe/index.ts` :
    ```typescript
    const openAiFormData = new FormData()
    openAiFormData.append('file', audioBlob, 'audio.m4a')
    openAiFormData.append('model', 'whisper-1')
    openAiFormData.append('prompt', 'Ici Camp Yabassi. Extrais la marque et la pièce auto en français : Toyota, Nissan, Mercedes, Amortisseur, Cardan, Crémaillère.')
    ```
*   **TP 3.1 (4h cron) — L'Ancre de Contexte du Jargon de Camp Yabassi :** Concevoir une invite d'ingénierie contextuelle capable de forcer Whisper à traduire instantanément des expressions vernaculaires ou phonétiques du goudron (ex: *« Toyo »*, *« l'amorto »*, *« la fesse de lézard de la Benzo »*) en entités strictes conformes aux catalogues relationnels (`Toyota`, `Amortisseur`, `Mercedes`) avec un WER inférieur à 2 %.
*   **Ressources :** Stanford *CS224U: Natural Language Understanding - Context Engineering* ; *DeepLearning.AI Prompt Engineering for Engineers* ; Documentation officielle *OpenAI Speech-to-Text Prompt Optimization*.

### 🛠️ Module 3.2 : Développement Serverless & Edge Computing (Deno & TypeScript)
*   **Calendrier :** Semaines 5 à 8 (Mois 8)
*   **Programme :**
    *   *Semaines 5-6 :* Primitives du Runtime Deno & Isolation de Soute (*V8 Sandboxing*). Sécurité par isolation stricte des permissions, résolution native des modules par URLs, compilation Just-In-Time (JIT) via le moteur V8. Gestion avancée des `Promises` et des chaînages de requêtes asynchrones `fetch`.
    *   *Semaines 7-8 :* Manipulation de Flux Multiparts & Form-Data Serverless. Capture, déballage et reconstruction de charges utiles multipartitiques (`req.formData()`) en streaming mémoire vive sans écriture persistance sur le disque cloud. Validation périphérique d'origine CORS.
*   **Code Swintel Fil Rouge :** Plomberie réseau asynchrone et serverless de l'Edge Function `index.ts` :
    ```typescript
    import { serve } from "https://deno.land"
    const corsHeaders = {
      'Access-Control-Allow-Origin': '*',
      'Access-Control-Allow-Headers': 'authorization, x-client-info, apikey, content-type',
    }
    serve(async (req) => {
      if (req.method === 'OPTIONS') { return new Response('ok', { headers: corsHeaders }) }
      const formData = await req.formData()
      const audioFile = formData.get('file')
    ```
*   **TP 3.2 (4h cron) — Le Proxy Multi-Tenant et Intercepteur CORS Deno :** Durcir le bloc CORS et l'en-tête d'authentification pour restreindre l'accès à la fonction : seules les requêtes provenant de l'APK fil rouge certifiée et contenant la signature matérielle exacte de la flotte sont autorisées, rejetant toute requête externe en moins de 2 ms.
*   **Ressources :** MIT OpenCourseWare *Distributed Systems & Edge Computing Platforms* ; *TypeScript Deep Dive* (Basarat Ali Syed) ; Documentation officielle *Deno Manual (Runtime APIs & Security Sandboxing)*.

### 🛠️ Module 3.3 : Traitement Automatique du Langage Naturel (NLP) & Classification Sémantique
*   **Calendrier :** Semaines 9 à 11 (Mois 9)
*   **Programme :**
    *   *Semaines 9-10 :* Reconnaissance d'Entités Nommées (NER - *Named Entity Recognition*) Textuelles. Concepts mathématiques et statistiques de la tokenisation, de la racinisation (*stemming*) et de la détection de mots-clés sous contrainte de bruit sémantique.
    *   *Semaine 11 :* Algorithmes de calcul de similarité textuelle floue (distance de Jaro-Winkler et distance d'édition de Levenshtein codée nativement dans un espace métrique discret). Conception de structures d'aiguillage algorithmiques et de routes de repli dynamiques (*Fallbacks*).
*   **TP 3.3 (4h cron) — Le Traducteur de Jargon et Classificateur Sémantique Flou :** Détruire la logique d'inclusion stricte `.includes('crémaillère')` qui échoue en cas de faute orthographique, et implémenter à la place un algorithme de calcul de distance de Levenshtein codé nativement en TypeScript/Deno. Si Whisper transcrit *« cremaier »* ou *« amotiseur »*, le script doit calculer la distance statistique minimale et corriger de force en `'Crémaillère'` ou `'Amortisseur'` en moins de 10 ms.
*   **Ressources :** Stanford *CS276: Information Retrieval & Text Mining* ; Carnegie Mellon University *Natural Language Processing - Lexical Semantics* ; *Foundations of Statistical Natural Language Processing* (Christopher D. Manning).

### 🛠️ Module 3.4 : Fondements Mathématiques des Réseaux de Neurones, Optimisation SQL & Indexation Vectorielle
*   **Calendrier :** Semaines 12 à 17 (Mois 10 & Transition Mois 11)
*   **Programme :**
    *   *Semaine 12 :* Algèbre Linéaire Multilinéaire & Géométrie des Plongements (*Embeddings*), similarité cosinus BLAS, fonctions d'activation (ReLU, GELU, Sigmoïde, Softmax stable) et théorème d'approximation universelle.
    *   *Semaine 13 :* Calcul Différentiel, Optimisation & Rétropropagation (*Chain Rule*), SGD vs Adam, initialisation Xavier/He et export JSON vers Deno Edge.
    *   *Semaine 14 :* Architecture Transformers (*Scaled Dot-Product Attention* $Q, K, V$), Multi-Head Attention, FFT / spectrogrammes Log-Mel et **TP 3.4**.
    *   *Semaine 15 :* Autopsie de l'anti-pattern $N+1$ Query dans `moteur_courtage.dart`, loi d'Amdahl sur réseau mobile 3G/4G, jointures externes `LEFT JOIN` et **TP 3.14**.
    *   *Semaine 16 :* Encodeurs contrastifs, intégration bout en bout Swintel V3 et soutenances orales des TP 3.4 & TP 3.14.
    *   *Semaine 17 (Passerelle Vectorielle) :* Persistance vectorielle PostgreSQL (`pgvector`, type `vector(d)`), opérateur de distance cosinus `<=>` (`1 - (u <=> v)`), théorie des graphes hiérarchiques navigables **HNSW** (`m`, `ef_construction`, `ef_search` vs balayage exact $\mathcal{O}(N \cdot d)$) et encapsulation RPC (`match_pieces_swintel`).
*   **TP 3.4 (4h cron) — La Fonderie du Perceptron Matriciel (NumPy pur) :** Coder de A à Z en Python/NumPy pur un réseau *Feedforward* complet (propagation avant, perte *Cross-Entropy*, rétropropagation analytique par *Chain Rule* et *Gradient Checking* $< 10^{-6}$).
*   **TP 3.14 (4h cron) — Le Sabrage du N+1 Query (Vue Cloud Agrégée) :** Créer la vue SQL `vue_fiabilite_magasins` unifiant `Magasins` et `BonusCourtage` par `LEFT JOIN` et `SUM` serveur (`< 2 ms`) pour éliminer la boucle lente côté mobile.
*   **TP 3.15 (4h cron — Passerelle Semaine 17) — La Soute Vectorielle `pgvector` & Graphe `HNSW` :** Activer `pgvector`, normaliser $L_2$ les vecteurs d'embeddings, construire un index `HNSW` (`vector_cosine_ops`) et exposer la fonction RPC `match_pieces_swintel` sous `15 ms`.
*   **Ressources :** Stanford *CS231n* ; Carnegie Mellon *10-701* ; *Deep Learning* (Goodfellow, Bengio & Courville) ; Malkov & Yashunin (*Efficient and robust approximate nearest neighbor search using HNSW graphs*).

### 📁 Mini-Projet de Fin de Semestre 3 (Semaines 18 à 21 — Mois 11 — Durée : 1 Mois)
*   **Nom du Projet :** L'Engin Local d'Embeddings et de Similarité Cosinus Spécialisé Automobile.
*   **Mission (En Binômes) :** Projeter le texte issu de Whisper dans un espace de plongement sémantique (*Embeddings*) de dimension $d = 768$ (ou $d = 8$ sur banc de test), calculer la similarité cosinus normalisée et exploiter l'indexation vectorielle `pgvector` + `HNSW` de Supabase pour garantir un appariement sémantique des pièces détachées sous **$15\text{ ms}$** :
    $$\text{Sim}(\mathbf{A}, \mathbf{B}) = \frac{\mathbf{A} \cdot \mathbf{B}}{\Vert\mathbf{A}\Vert \Vert\mathbf{B}\Vert} = \frac{\sum_{i=1}^{n} A_i B_i}{\sqrt{\sum_{i=1}^{n} A_i^2} \sqrt{\sum_{i=1}^{n} B_i^2}}$$

### 🏁 Bilan d'Étape & Livrables Projet Fil Rouge (Fin du Mois 11 — Semaine 21)
*   **Livrables Techniques :** L'écosystème Swintel possède une intelligence sémantique déportée sur le Cloud (`Whisper` + `Deno Edge` + `Levenshtein` + `Perceptron` + `pgvector/HNSW`).
*   **Passeport de Compétences :** AI Engineering, Context & Prompt Engineering, Serverless Deno Edge, Fuzzy NLP, Algèbre Vectorielle & Backpropagation, Similarité Cosinus & Indexation HNSW.
*   **Métiers Praticables :** AI Engineer, NLP Specialist, Backend Edge Developer, Context Engineer, Prompt Engineer.

---

## 🧭 ARCHITECTURE DES 3 MAJEURES DE SPÉCIALISATION (SEMESTRE 3 — MOIS 9 À 12)
* **Majeure A — AI & Context Engineering (Modules 3.1 à 3.5) :** Intègre le **Module 3.5 (LLMs Structurés, Tool Calling / MCP & Évaluation RAGAS)** — `TP 3.16` (4h cron : validation stricte JSON Schema + appels d'outils déterministes + calcul des scores *Faithfulness / Relevance* et FinOps tokens).
* **Majeure B — Big Data & Cloud Architecture (Module 3.6) :** Orchestration de pipelines distribués (DAGs Airflow/Dagster), **Infrastructure-as-Code (Terraform/OpenTofu, VPC/IAM/S3)**, observabilité (**OpenTelemetry + Prometheus/Grafana**) & FinOps Cloud — `TP 3.17` (4h cron).
* **Majeure C — Cybersécurité & DevSecOps (Module 3.7) :** Cryptographie appliquée (**Supabase Vault `pgsodium`, AEAD `XChaCha20-Poly1305`**, PKI/TLS), **Sécurité Offensive & Défensive API/Web (OWASP Top 10 API, exploitation/remédiation IDOR, attaques JWT)** & détection d'intrusion SOC/SIEM — `TP 3.18` (4h cron).

### 🎓 Certification Intermédiaire S3 (Fin du Mois 12 — Semaine 16)
* **Certificat Délivré :** **Certificat S3 — Spécialiste Technique Certifié (Majeure A, B ou C)**.
* **Métiers Exercables Immédiatement :** *Maj. A :* Context & Prompt Engineer, AI Application Developer • *Maj. B :* Big Data Engineer, Cloud Infrastructure Engineer • *Maj. C :* Pentester Junior (Mobile & API), Analyste SOC / Ingénieur DevSecOps.
