# 🔬 LAB INTENSIF : TP 1.11 — LE « SCANNER DU PREMIER RÉVEIL »
## Département : Data, IA & Edge Systems — Projet Fil Rouge Swintel
## Module associé : Module 1.13 — Extraction Chirurgicale et Évitement de Latence au Réveil
## Durée : 4 heures cron (13h30 - 17h30) | Modalité : 100 % Individuel

---

## 🎯 1. CONTEXTE TERRAIN (RÉVEIL ÉCRAN COURTAGE, DOUALA)
Au démarrage de `lib/moteur_courtage.dart`, la méthode `_verifierSiUneReponseExisteDeja()` contrôle si un vendeur du marché a déjà répondu pendant l'ouverture de l'écran. Télécharger la liste complète des alertes (`SELECT *`) consomme inutilement le forfait 3G/4G et ralentit l'affichage sur les terminaux de terrain.

---

## 🛠️ 2. VOTRE MISSION D'INGÉNIERIE
Vous devez concevoir un banc de mesure réseau en Dart comparant l'extraction brute (`SELECT *`) face à l'extraction chirurgicale (`.select('statut_alerte').order('created_at', ascending: false).limit(1).maybeSingle()`) et prouver une réduction supérieure à **60 %** du trafic JSON.

### Étape 1 : Déploiement Cloud & Injection des 10 Alertes de Benchmark
1. Ouvrez votre projet Supabase et exécutez `seed_tp_1_11.sql` dans le **SQL Editor**.
2. Vérifiez que `SUPABASE_URL` et `SUPABASE_ANON_KEY` sont actives dans votre terminal, puis ouvrez `tp_1_11_starter.dart`.

### Étape 2 : Mesure d'Octets & Requête Chirurgicale (`TODO 1` & `TODO 2`)
* **`TODO 1` (`mesurerRequeteBrute`) :** Effectuer `GET /rest/v1/AlertesBench?select=*` et retourner la taille exacte du corps UTF-8 en octets (`utf8.encode(body).length`).
* **`TODO 2` (`mesurerRequeteChirurgicale`) :** Effectuer `GET /rest/v1/AlertesBench?select=statut_alerte&order=created_at.desc&limit=1` avec l'en-tête `Accept: application/vnd.pgrst.object+json` (équivalent `.maybeSingle()`) et retourner `{'octets': tailleOctets, 'statut': statutAlerte}`.

### Étape 3 : Preuve de Réduction $\ge 60\%$ & Audit Cloud (`TODO 3`)
Dans `executerBenchmarkReveil()`, calculez le pourcentage de réduction $\tau = (1 - \text{octetsChirurgicaux} / \text{octetsBruts}) \times 100$ et insérez le résultat dans `public."AuditBenchmarkReseau"`.

---

## 📁 3. FICHIERS MIS À DISPOSITION
* `seed_tp_1_11.sql` : Script SQL créant `public."AlertesBench"` (10 alertes) et `public."AuditBenchmarkReseau"`.
* `tp_1_11_starter.dart` : Programme Dart contenant les zones `TODO 1`, `TODO 2` et `TODO 3` à compléter et exécuter via `dart run tp_1_11_starter.dart`.

---

## ⚖️ 4. CRITÈRES DE RECETTE TECHNIQUE (17H15 PILE)
1. **Réduction Réseau $\ge 60\%$ (6 pts) :** Le script prouve une baisse d'au moins **60 %** des octets téléchargés (attendu : > 95 %) et extrait `reponse_ORNY_AUTO`.
2. **Traçabilité Cloud (`AuditBenchmarkReseau`) (6 pts) :** Le rapport chiffré est enregistré dans `public."AuditBenchmarkReseau"`.
3. **Rigueur et Défense Orale (8 pts) :** Explication au tableau de la projection relationnelle $\pi$, de l'en-tête PostgREST `Accept: application/vnd.pgrst.object+json` et de la différence entre `.single()` et `.maybeSingle()`.

---

## 📚 5. RESSOURCES AUTORISÉES (BILINGUES EN / FR)
* 🇬🇧 **Livres & Cours :** **Ilya Grigorik (O'Reilly)** (*High Performance Browser Networking*) & **CMU 15-445** (*Projection Pushdown*).
* 🇬🇧 **Docs :** **PostgREST Singular Responses** (`application/vnd.pgrst.object+json`) & **Supabase Flutter Docs** (`.limit()`, `.maybeSingle()`).
* 🇫🇷 **Francophones :** **INRIA / CNAM** (*Optimisation des Requêtes et Latence Réseau Mobile*) & **Documentation Supabase FR**.
* 🤖 **Copilote IA :** Autorisé pour la vérification syntaxique, mais toute incapacité à justifier le code entraînera l'invalidation du TP.
