# 🔬 LAB INTENSIF : TP 3.1 — L'« ANCRE DE CONTEXTE DU JARGON DE CAMP YABASSI »
## Département : Data, IA & Edge Systems — Projet Fil Rouge Swintel (Semestre 3)
## Module associé : Module 3.1 — Context Engineering & Few-Shot Prompting
## Durée : 4 heures cron (13h30 - 17h30) | Modalité : 100 % Individuel

---

## 🎯 1. CONTEXTE TERRAIN (PIPELINE VOCAL WHISPER, CAMP YABASSI)
Dans l'Edge Function `supabase/functions/whisper-transcribe/index.ts`, Whisper-1 reçoit des notes vocales enregistrées à Camp Yabassi (Douala) mêlant argot atelier (*« amorto »*, *« Toyo »*, *« fesse de lézard de la Benzo »*, *« cremaier »*), anglais et Pidgin. Si le `prompt` dépasse **224 tokens BPE**, OpenAI le tronque silencieusement ; s'il manque un garde-fou audio (`taille_octets < 2048`) ou une liste blanche (*Allowlist*), un klaxon de 0.3s déclenche une hallucination et un JSON malformé pollue `public."Alertes"`.

---

## 🛠️ 2. VOTRE MISSION D'INGÉNIERIE (TYPESCRIPT / DENO)
Vous devez concevoir l'ancre contextuelle *Few-Shot* et le parseur déterministe de `whisper-transcribe` en respectant le budget BPE ($\le 220$ tokens) et une latence de post-traitement $< 5\text{ ms}$.

### Étape 1 : Déploiement Cloud & Injection du Corpus Camp Yabassi
1. Ouvrez votre projet Supabase de test et exécutez `seed_tp_3_1.sql` dans le **SQL Editor**.
2. Vérifiez que `SUPABASE_URL` et `SUPABASE_ANON_KEY` sont exportées dans votre terminal IDX, puis ouvrez `tp_3_1_starter.ts`.

### Étape 2 : Budget BPE (< 220 Tokens) & Garde-Fou Audio (`TODO 1` & `TODO 2`)
* **`TODO 1` (`SYSTEM_PROMPT_YABASSI` & `estimerTokensBPE`) :** Rédiger un prompt *Few-Shot* compact traduisant le jargon (`Toyo=Toyota`, `Benzo=Mercedes`, `amorto=Amortisseur`, `fesse de lezard=Feu arriere`, `cremaier=Cremaillere`) en JSON strict `{"marque":"...","piece":"..."}`, et vérifier que `estimerTokensBPE(SYSTEM_PROMPT_YABASSI) <= 220`.
* **`TODO 2` (`extraireEtBlindageJSON`) :** Rejeter tout audio de moins de **2048 octets** (`REJET_AUDIO_COURT`), extraire l'objet JSON même entouré de texte parasite, normaliser les entités et filtrer via une *Allowlist* stricte (repli sur `'Toutes marques'` / `'Pièce générale'`).

### Étape 3 : Calcul WER, Métrologie < 5 ms & Audit Cloud (`TODO 3`)
Dans `executerAuditContexteWhisper()`, interrogez `public."CorpusVocalYabassi"`, mesurez la latence de traitement via `performance.now()` (< 5 ms), calculez le taux d'erreur `wer_pct` et insérez chaque audit dans `public."AuditContexteWhisper"`.

---

## 📁 3. FICHIERS MIS À DISPOSITION
* `seed_tp_3_1.sql` : Script SQL créant `public."CorpusVocalYabassi"` (6 cas terrain pièges) et `public."AuditContexteWhisper"`.
* `tp_3_1_starter.ts` : Programme TypeScript/Deno contenant les zones `TODO 1`, `TODO 2` et `TODO 3` à compléter et exécuter via `deno run --allow-net --allow-env tp_3_1_starter.ts`.

---

## ⚖️ 4. CRITÈRES DE RECETTE TECHNIQUE (17H15 PILE)
1. **Précision Sémantique & Budget BPE <= 220 tokens (7 pts) :** Les 6 cas du corpus sont résolus avec un `wer_pct` moyen < 2 %, rejet propre de la ligne 5 (`REJET_AUDIO_COURT`) et blocage de l'injection vocale ligne 6.
2. **Traçabilité Cloud (`AuditContexteWhisper`) (7 pts) :** Les **6 audits** sont enregistrés dans `public."AuditContexteWhisper"` avec `duree_ms < 5`.
3. **Rigueur et Défense Orale (6 pts) :** Justification mathématique du conditionnement Bayésien $P(Y_t \vert C, Y_{<t}, X)$, de la limite BPE des 224 tokens et de la sécurité *Allowlist*.

---

## 📚 5. RESSOURCES AUTORISÉES (BILINGUES EN / FR)
* 🇬🇧 **Universités & Recherche :** **OpenAI Speech-to-Text Docs** (*Prompting & WER*), **Stanford CS224U** (*Context Engineering & In-Context Learning*) & **DeepLearning.AI** (*Prompt Engineering*).
* 🇬🇧 **Docs & Standards :** **Deno Manual** (*Runtime APIs & Fetch*), **MDN Web Docs** (`JSON.parse`, `RegExp`) & **OpenAI Tokenizer (BPE)**.
* 🇫🇷 **Francophones :** **Hugging Face NLP Course (FR)** (*Tokenisation BPE & Encodeur-Décodeur*) & **INRIA / Collège de France** (*Reconnaissance Automatique de la Parole*).
* 🤖 **Copilote IA :** Autorisé pour la vérification syntaxique, mais toute incapacité à justifier le code entraînera l'invalidation du TP.
