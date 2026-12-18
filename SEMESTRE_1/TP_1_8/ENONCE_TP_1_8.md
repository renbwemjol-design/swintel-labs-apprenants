# 🔬 LAB INTENSIF : TP 1.8 — LE « GARDIEN DE SOUTE » (VALIDATION MIME CLOUD)
## Département : Data, IA & Edge Systems — Projet Fil Rouge Swintel
## Module associé : Module 1.11 — Ingestion Cloud de Flux Binaires (Storage Backend API)
## Durée : 4 heures cron (13h30 - 17h30) | Modalité : 100 % Individuel

---

## 🎯 1. CONTEXTE TERRAIN (SOUTENANCE STORAGE SUPABASE, DOUALA)
Dans `lib/creer_alerte.dart`, les gérants téléversent des notes vocales vers le bucket Storage `alertes_audio`. Sans garde-fou strict sur le type MIME, la taille binaire et les octets magiques (*Magic Bytes*), un terminal défaillant ou un acteur malveillant peut saturer le bucket gratuit avec des vidéos lourdes (> 5 Mo), des photos ou un exécutable Windows (`4D5A` / `MZ`) renommé en `.m4a`.

---

## 🛠️ 2. VOTRE MISSION D'INGÉNIERIE
Vous devez coder en Dart le pare-feu d'ingestion binaire du bucket `alertes_audio` et auditer les 4 flux entrants enregistrés dans Supabase.

### Étape 1 : Déploiement Cloud & Injection des Flux Tests
1. Ouvrez votre projet Supabase et exécutez `seed_tp_1_8.sql` dans le **SQL Editor**.
2. Vérifiez que `SUPABASE_URL` et `SUPABASE_ANON_KEY` sont actives dans votre terminal, puis ouvrez `tp_1_8_starter.dart`.

### Étape 2 : Triple Verrou de Validation Binaire (`TODO 1` & `TODO 2`)
* **`TODO 1` (`verifierSignatureM4a`) :** Vérifier que l'en-tête hexadécimal `magicHeader` contient la signature ISO Base Media `'66747970'` (`ftyp` en ASCII, caractéristique des conteneurs `.m4a` / MP4).
* **`TODO 2` (`validerFichierSoute`) :** Appliquer les 3 règles cumulatives :
  1. `mimeDeclare == 'audio/m4a'` (sinon rejeter avec motif `'MIME_INVALIDE'`).
  2. `tailleOctets <= 5242880` (`5 * 1024 * 1024` octets = 5 MiB, sinon rejeter avec `'TAILLE_DEPASSEE_5MO'`).
  3. `verifierSignatureM4a(magicHeader) == true` (sinon rejeter avec `'MAGIC_BYTES_CORROMPUS'`).

### Étape 3 : Journalisation d'Audit Cloud (`TODO 3`)
Dans `filtrerSouteAudio()`, interrogez `public."FluxBinairesEntrants"` via l'API REST Supabase, appliquez le triple verrou à chacun des 4 fichiers et insérez le verdict (`'ACCEPTE'` ou `'REJETE'` + `motif_rejet`) dans `public."AuditSouteStorage"`.

---

## 📁 3. FICHIERS MIS À DISPOSITION
* `seed_tp_1_8.sql` : Script SQL créant `public."FluxBinairesEntrants"` (4 fichiers tests) et `public."AuditSouteStorage"`.
* `tp_1_8_starter.dart` : Programme Dart contenant les zones `TODO 1`, `TODO 2` et `TODO 3` à compléter et exécuter via `dart run tp_1_8_starter.dart`.

---

## ⚖️ 4. CRITÈRES DE RECETTE TECHNIQUE (17H15 PILE)
1. **Précision du Triple Verrou (6 pts) :** Sur les 4 fichiers tests, seul `alerte_yabassi_01.m4a` est `'ACCEPTE'` ; les 3 autres sont `'REJETE'` avec leurs motifs exacts (`TAILLE_DEPASSEE_5MO`, `MIME_INVALIDE`, `MAGIC_BYTES_CORROMPUS`).
2. **Traçabilité Cloud (`AuditSouteStorage`) (6 pts) :** Les **4 verdicts** sont enregistrés dans `public."AuditSouteStorage"`.
3. **Rigueur et Défense Orale (8 pts) :** Explication au tableau de la différence entre extension de fichier, en-tête `Content-Type` et *Magic Bytes* (`ftyp`), ainsi que l'écriture de la politique RLS `storage.objects`.

---

## 📚 5. RESSOURCES AUTORISÉES (BILINGUES EN / FR)
* 🇬🇧 **Documentation Officielle :** **Supabase Storage Security Deep-Dive** (*Bucket Policies, `storage.objects` RLS & `uploadBinary` FileOptions*) & **RFC 2046 / RFC 6381** (*MIME Media Types & ISO Base Media File Format*).
* 🇬🇧 **Cours de Référence :** **Stanford CS253** (*Web & Mobile Security — File Upload Vulnerabilities & MIME Spoofing*).
* 🇫🇷 **Références Francophones :** **ANSSI (France)** (*Sécurisation des téléversements de fichiers et contrôle des types MIME*) & **Documentation Supabase en Français** (*Sécurité des Buckets Storage*).
* 🤖 **Copilote IA :** Autorisé pour la vérification syntaxique, mais toute incapacité à justifier le code entraînera l'invalidation du TP.
