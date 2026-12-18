# 🔬 LAB INTENSIF : TP 3.2 — LE « PROXY MULTI-TENANT ET INTERCEPTEUR CORS DENO »
## Département : Data, IA & Edge Systems — Projet Fil Rouge Swintel (Semestre 3)
## Module associé : Module 3.2 — Développement Serverless & Edge Computing (Deno & TypeScript)
## Durée : 4 heures cron (13h30 - 17h30) | Modalité : 100 % Individuel

---

## 🎯 1. CONTEXTE TERRAIN (PASSERELLE EDGE WHISPER, CAMP YABASSI)
Dans `supabase/functions/whisper-transcribe/index.ts`, la politique CORS ouverte (`Access-Control-Allow-Origin: '*'`) et l'absence de vérification cryptographique exposent la passerelle OpenAI Whisper aux appels externes frauduleux et au rejeu de paquets sur les réseaux Wi-Fi publics de Douala. Vous devez concevoir un filtre d'entrée *Fail-Fast* en TypeScript/Deno exécuté en **moins de 2 ms** autorisant uniquement l'APK certifiée de Camp Yabassi et le portail administrateur officiel.

---

## 🛠️ 2. VOTRE MISSION D'INGÉNIERIE (TYPESCRIPT / DENO)
Implémentez le middleware de sécurité multi-tenant et auditez les 6 requêtes simulées dans Supabase en garantissant un temps de décision **$< 2\text{ ms}$** par requête.

### Étape 1 : Déploiement Cloud & Injection des Cas de Test
1. Ouvrez votre projet Supabase de test (`banc-essai-jour-3`) et exécutez `seed_tp_3_2.sql` dans le **SQL Editor**.
2. Vérifiez que `SUPABASE_URL` et `SUPABASE_ANON_KEY` sont actives dans votre terminal IDX, puis ouvrez `tp_3_2_starter.ts`.

### Étape 2 : Filtrage CORS, Anti-Replay & Signature HMAC (`TODO 1` & `TODO 2`)
* **`TODO 1` (`validerOrigineCORS`) :** Autoriser les requêtes mobiles natives sans en-tête `Origin` (`origin === null`) ainsi que les origines inscrites dans `ALLOWED_ORIGINS` (`https://swintel.cm`, `http://localhost:3000`). Rejeter toute autre origine avec le code **403** (`CORS_DENIED`).
* **`TODO 2` (`evaluerRequeteMultiTenant`) :** Appliquer en ordre *Fail-Fast* : (1) contrôle CORS (`403`), (2) fenêtre temporelle anti-rejeu `Math.abs(delta_timestamp_sec) <= 60` (`401`, `REPLAY_EXPIRED`), (3) signature HMAC-SHA256 valide (`401`, `INVALID_HMAC`) et (4) enrôlement flotte `FLOTTE_ACTIVE` (`403`, `DEVICE_NOT_ENROLLED`).

### Étape 3 : Métrologie < 2 ms & Audit Cloud (`TODO 3`)
Dans `executerAuditProxyEdge()`, interrogez `public."RequetesProxySimulateur"`, mesurez le temps de filtrage via `performance.now()` (< 2 ms) et insérez chaque décision dans `public."AuditProxyEdge"`.

---

## 📁 3. FICHIERS MIS À DISPOSITION
* `seed_tp_3_2.sql` : Script SQL créant `public."RequetesProxySimulateur"` (6 requêtes tests) et `public."AuditProxyEdge"`.
* `tp_3_2_starter.ts` : Programme TypeScript/Deno contenant les zones `TODO 1`, `TODO 2` et `TODO 3` à compléter et exécuter via `deno run --allow-net --allow-env tp_3_2_starter.ts`.

---

## ⚖️ 4. CRITÈRES DE RECETTE TECHNIQUE (17H15 PILE)
1. **Filtrage CORS, Anti-Replay & Signature APK (7 pts) :** Les 6 requêtes sont exactement arbitrées (`200` pour APK/Admin légitimes, `403` sur CORS piraté ou terminal non enrôlé, `401` sur rejeu expiré ou HMAC invalide).
2. **Budget Latence < 2 ms & Audit Cloud (`AuditProxyEdge`) (7 pts) :** Les **6 audits** sont enregistrés dans `public."AuditProxyEdge"` avec `duree_ms < 2`.
3. **Rigueur et Défense Orale (6 pts) :** Justification de la gestion `origin === null` sur mobile natif, de la comparaison en temps constant Web Crypto et du pipeline *Fail-Fast*.

---

## 📚 5. RESSOURCES AUTORISÉES (BILINGUES EN / FR)
* 🇬🇧 **Docs & Standards :** **Deno Manual** (*Runtime APIs & Permissions*), **MDN Web Docs** (*CORS*, *Web Crypto API `SubtleCrypto`*) & **Supabase Edge Functions Docs**.
* 🇬🇧 **Systèmes Distribués :** **MIT OpenCourseWare 6.824** (*Distributed Systems*) & **TypeScript Deep Dive** (Basarat Ali Syed).
* 🇫🇷 **Francophones :** **INRIA / École Polytechnique** (*Sécurité Web et Cryptographie Appliquée*) & **Documentation MDN / TypeScript FR**.
* 🤖 **Copilote IA :** Autorisé pour la vérification syntaxique, mais toute incapacité à justifier le code entraînera l'invalidation du TP.
