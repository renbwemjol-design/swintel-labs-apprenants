# 🔬 LAB INTENSIF : TP 2.1 — LE « PURGEUR DE SAISIE TEXTUELLE SOUS GOOGLE IDX »
## Département : Data, IA & Edge Systems — Projet Fil Rouge Swintel (Semestre 2)
## Module associé : Module 2.1 — Data Cleaning et Algorithmique de Chaînes
## Durée : 4 heures cron (13h30 - 17h30) | Modalité : 100 % Individuel

---

## 🎯 1. CONTEXTE TERRAIN (TRANSCRIPTION WHISPER, CAMP YABASSI)
Dans l'Edge Function `supabase/functions/whisper-transcribe/index.ts`, la transcription vocale renvoyée par OpenAI Whisper contient souvent des accents irréguliers (`cremaillère`), des fautes phonétiques du terrain (*« amortiseur »*, *« amotiseur »*) ou des espaces vides. Sans normalisation Unicode **NFD** ni dictionnaire de synonymes rapide, le routage échoue vers `'Toutes marques'` / `'Pièce générale'`.

---

## 🛠️ 2. VOTRE MISSION D'INGÉNIERIE (TYPESCRIPT / DENO)
Vous devez concevoir un moteur de nettoyage lexical en TypeScript/Deno s'exécutant en moins de **15 ms** et auditer les 5 transcriptions enregistrées dans Supabase.

### Étape 1 : Déploiement Cloud & Injection des Transcriptions Brutes
1. Ouvrez votre projet Supabase et exécutez `seed_tp_2_1.sql` dans le **SQL Editor**.
2. Vérifiez que `SUPABASE_URL` et `SUPABASE_ANON_KEY` sont actives dans votre terminal IDX, puis ouvrez `tp_2_1_starter.ts`.

### Étape 2 : Normalisation Unicode NFD & Dictionnaire (`TODO 1` & `TODO 2`)
* **`TODO 1` (`normaliserUnicodeNFD`) :** Convertir en minuscules, décomposer via `.normalize("NFD")`, supprimer les diacritiques (`[\u0300-\u036f]`) et nettoyer les espaces multiples.
* **`TODO 2` (`extraireEntitesAuto`) :** Utiliser un dictionnaire de synonymes pour mapper les variantes (`amortisseur`, `amortiseur`, `amotiseur` -> `'Amortisseur'` ; `cremaillere` -> `'Crémaillère'` ; `plaquette` -> `'Plaquettes de frein'`) et les marques (`toyota` -> `'Toyota'`, `mercedes` -> `'Mercedes'`), avec replis `'Toutes marques'` et `'Pièce générale'`.

### Étape 3 : Métrologie < 15 ms & Audit Cloud (`TODO 3`)
Dans `executerPurgeLexicale()`, interrogez `public."TranscriptionsBrutesWhisper"`, mesurez le temps d'extraction via `performance.now()` (< 15 ms) et insérez chaque résultat dans `public."AuditNettoyageLexical"`.

---

## 📁 3. FICHIERS MIS À DISPOSITION
* `seed_tp_2_1.sql` : Script SQL créant `public."TranscriptionsBrutesWhisper"` (5 phrases tests) et `public."AuditNettoyageLexical"`.
* `tp_2_1_starter.ts` : Programme TypeScript/Deno contenant les zones `TODO 1`, `TODO 2` et `TODO 3` à compléter et exécuter via `deno run --allow-net --allow-env tp_2_1_starter.ts`.

---

## ⚖️ 4. CRITÈRES DE RECETTE TECHNIQUE (17H15 PILE)
1. **Précision Sémantique & Budget < 15 ms (6 pts) :** Les 5 transcriptions sont correctement mappées (`Amortisseur`, `Crémaillère`, `Plaquettes de frein`, et repli `Toutes marques` / `Pièce générale` sur la ligne vide) avec `duree_ms < 15`.
2. **Traçabilité Cloud (`AuditNettoyageLexical`) (6 pts) :** Les **5 audits** sont enregistrés dans `public."AuditNettoyageLexical"`.
3. **Rigueur et Défense Orale (8 pts) :** Explication de la décomposition Unicode NFD (`U+0300`..`U+036F`), de la complexité linéaire $\mathcal{O}(N)$ vs ReDoS $\mathcal{O}(2^N)$ et des structures de repli.

---

## 📚 5. RESSOURCES AUTORISÉES (BILINGUES EN / FR)
* 🇬🇧 **Universités & Livres :** **Stanford CS224N** (*NLP*), **CMU 15-451** (*String Matching*), **Jurafsky & Martin** (*Speech and Language Processing*) & **Russ Cox** (*Regular Expression Matching*).
* 🇬🇧 **Docs & Standards :** **Unicode UAX #15 (NFD)**, **MDN Web Docs** (`String.prototype.normalize`) & **Deno Manual**.
* 🇫🇷 **Francophones :** **INRIA / LIP6** (*Traitement Automatique des Langues*) & **École 42 / CNAM** (*Algorithmique du Texte*).
* 🤖 **Copilote IA :** Autorisé pour la vérification syntaxique, mais toute incapacité à justifier le code entraînera l'invalidation du TP.
