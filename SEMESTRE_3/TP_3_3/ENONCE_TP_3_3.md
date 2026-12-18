# 🔬 LAB INTENSIF : TP 3.3 — LE « TRADUCTEUR DE JARGON ET CLASSIFICATEUR SÉMANTIQUE FLOU »
## Département : Data, IA & Edge Systems — Projet Fil Rouge Swintel (Semestre 3)
## Module associé : Module 3.3 — Traitement Automatique du Langage Naturel (NLP) & Classification Sémantique
## Durée : 4 heures cron (13h30 - 17h30) | Modalité : 100 % Individuel

---

## 🎯 1. CONTEXTE TERRAIN (ROUTAGE SÉMANTIQUE, CAMP YABASSI)
Dans l'Edge Function `supabase/functions/whisper-transcribe/index.ts` et le radar mobile, la recherche stricte par inclusion (`.includes('crémaillère')`) échoue dès que Whisper transcrit une déformation phonétique du terrain (*« cremaier »*, *« amotiseur »*, *« kardan »*, *« plakettes de frin »*, *« Mercedez »*, *« Nizan »*) ou de l'argot (*« Toyo »*, *« Benzo »*, *« fesse de lezard »*). Vous devez coder nativement en TypeScript/Deno un moteur métrique basé sur la **distance de Levenshtein** exécuté en **moins de 10 ms**.

---

## 🛠️ 2. VOTRE MISSION D'INGÉNIERIE (TYPESCRIPT / DENO)
Implémentez l'algorithme de programmation dynamique de Levenshtein et auditez les 6 transcriptions bruitées enregistrées dans Supabase en garantissant un temps de résolution **$< 10\text{ ms}$** par requête.

### Étape 1 : Déploiement Cloud & Injection des Transcriptions Floues
1. Ouvrez votre projet Supabase de test (`banc-essai-jour-3`) et exécutez `seed_tp_3_3.sql` dans le **SQL Editor**.
2. Vérifiez que `SUPABASE_URL` et `SUPABASE_ANON_KEY` sont actives dans votre terminal IDX, puis ouvrez `tp_3_3_starter.ts`.

### Étape 2 : Distance de Levenshtein & Traducteur de Jargon (`TODO 1` & `TODO 2`)
* **`TODO 1` (`distanceLevenshtein` & `similariteNormalisee`) :** Coder nativement la récurrence de Wagner-Fischer $\mathcal{O}(m \cdot n)$ en TypeScript pur (sans librairie externe) et calculer $S(u, v) = 1 - \frac{d_L(u, v)}{\max(\vert u \vert, \vert v \vert)} \in [0, 1]$.
* **`TODO 2` (`classifierTranscriptionFloue`) :** Normaliser le texte (Unicode NFD, minuscules), résoudre d'abord le jargon explicite (`Toyo` $\rightarrow$ `Toyota`, `Benzo` $\rightarrow$ `Mercedes`, `fesse de lezard` $\rightarrow$ `Feu arrière`), puis projeter chaque jeton sur le catalogue canonique avec un seuil de confiance $\tau = 0.65$ (repli sur `'Toutes marques'` / `'Pièce générale'`).

### Étape 3 : Métrologie < 10 ms & Audit Cloud (`TODO 3`)
Dans `executerAuditClassificationFloue()`, interrogez `public."TranscriptionsFlouesYabassi"`, mesurez le temps de résolution via `performance.now()` (< 10 ms) et insérez chaque résultat dans `public."AuditClassificationFloue"`.

---

## 📁 3. FICHIERS MIS À DISPOSITION
* `seed_tp_3_3.sql` : Script SQL créant `public."TranscriptionsFlouesYabassi"` (6 phrases pièges) et `public."AuditClassificationFloue"`.
* `tp_3_3_starter.ts` : Programme TypeScript/Deno contenant les zones `TODO 1`, `TODO 2` et `TODO 3` à compléter et exécuter via `deno run --allow-net --allow-env tp_3_3_starter.ts`.

---

## ⚖️ 4. CRITÈRES DE RECETTE TECHNIQUE (17H15 PILE)
1. **Résolution Floue & Jargon Vernaculaire (7 pts) :** Les 6 phrases sont résolues avec 100 % d'exactitude (`Crémaillère`, `Amortisseur`, `Cardan`, `Feu arrière`, `Plaquettes de frein`, et repli `Toutes marques` / `Pièce générale` sur la phrase hors-sujet #6).
2. **Budget Latence < 10 ms & Audit Cloud (`AuditClassificationFloue`) (7 pts) :** Les **6 audits** sont enregistrés dans `public."AuditClassificationFloue"` avec `duree_ms < 10`.
3. **Rigueur et Défense Orale (6 pts) :** Démonstration des axiomes d'espace métrique $( \Sigma^*, d_L )$, de la récurrence de Wagner-Fischer $\mathcal{O}(m \cdot n)$ et de l'arbitrage du seuil $\tau$.

---

## 📚 5. RESSOURCES AUTORISÉES (BILINGUES EN / FR)
* 🇬🇧 **Universités & Livres :** **Stanford CS276** (*Information Retrieval & Text Mining — Spelling Correction*), **CMU NLP** (*Lexical Semantics*), **Jurafsky & Martin** (*Speech and Language Processing*) & **Manning & Schütze** (*Foundations of Statistical NLP*).
* 🇬🇧 **Docs & Standards :** **MDN Web Docs** (`String.prototype.normalize("NFD")`) & **Deno Manual**.
* 🇫🇷 **Francophones :** **INRIA / LIP6** (*Traitement Automatique des Langues & Distance de Wagner-Fischer*) & **Collège de France** (*Algorithmique du texte*).
* 🤖 **Copilote IA :** Autorisé pour la vérification syntaxique, mais toute incapacité à justifier le code entraînera l'invalidation du TP.
