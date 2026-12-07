# 🔬 LAB INTENSIF : TP 1.13 — L'« AMORTISSEUR DE TEMPS DE RÉPONSE GPS »
## Département : Data, IA & Edge Systems — Projet Fil Rouge Swintel
## Module associé : Module 1.15 — Pipelines d'Ingestion d'Onboarding Multimédia & Résilience Capteurs
## Durée : 4 heures cron (13h30 - 17h30) | Modalité : 100 % Individuel

---

## 🎯 1. CONTEXTE TERRAIN (ENRÔLEMENT SOUS TÔLE ONDULÉE, DOUALA)
Dans `lib/ecran_enregistrement.dart`, la fonction `_capturerPositionMagasin()` géolocalise chaque boutique lors de son inscription. Sous les toitures en tôle métallique de Camp Yabassi ou au sous-sol du Marché Central, la puce GPS peut chercher les satellites pendant 30 à 45 secondes et figer l'application. Vous devez implémenter un verrou temporel strict (`timeLimit: const Duration(seconds: 3)`) qui avorte toute acquisition trop lente et applique les coordonnées de repli de Camp Yabassi (`4.0510, 9.7679`).

---

## 🛠️ 2. VOTRE MISSION D'INGÉNIERIE
Vous devez concevoir en Dart un amortisseur asynchrone GPS (`Future.timeout`) et tester la flotte de 4 capteurs enregistrés dans Supabase.

### Étape 1 : Déploiement Cloud & Injection des Sondes GPS
1. Ouvrez votre projet Supabase et exécutez `seed_tp_1_13.sql` dans le **SQL Editor**.
2. Vérifiez que `SUPABASE_URL` et `SUPABASE_ANON_KEY` sont actives dans votre terminal, puis ouvrez `tp_1_13_starter.dart`.

### Étape 2 : Sonde Simulée & Verrou Temporel 3 Secondes (`TODO 1` & `TODO 2`)
* **`TODO 1` (`interrogerCapteurBrut`) :** Simuler l'attente matérielle via `await Future.delayed(Duration(milliseconds: latenceMs))` puis retourner `{'lat': latCapteur, 'lng': lngCapteur}`.
* **`TODO 2` (`acquerirPositionSecurisee`) :** Encapsuler `interrogerCapteurBrut(...)` avec `.timeout(const Duration(seconds: 3))`. En cas de `TimeoutException`, basculer immédiatement sur `{'lat': 4.0510, 'lng': 9.7679, 'mode': 'REPLI_CAMP_YABASSI'}` (sinon `'FIX_SATELLITE'`).

### Étape 3 : Journalisation d'Acquisition GPS (`TODO 3`)
Dans `executerCampagneGps()`, interrogez `public."SondesGpsTerrain"`, appliquez l'amortisseur 3 secondes à chaque boutique et insérez le résultat (`boutique`, `lat_finale`, `lng_finale`, `mode_resolution`) dans `public."AuditAcquisitionGps"`.

---

## 📁 3. FICHIERS MIS À DISPOSITION
* `seed_tp_1_13.sql` : Script SQL créant `public."SondesGpsTerrain"` (4 capteurs tests) et `public."AuditAcquisitionGps"`.
* `tp_1_13_starter.dart` : Programme Dart contenant les zones `TODO 1`, `TODO 2` et `TODO 3` à compléter et exécuter via `dart run tp_1_13_starter.dart`.

---

## ⚖️ 4. CRITÈRES DE RECETTE TECHNIQUE (17H15 PILE)
1. **Amortisseur Temporel 3 Secondes (6 pts) :** `GARAGE AKWA CENTRE` (450 ms) et `BOUTIQUE NEW BELL` (1200 ms) obtiennent `'FIX_SATELLITE'` ; `HANGAR TOLE YABASSI 01` (6500 ms) et `SOUS-SOL MARCHE CENTRAL` (8000 ms) sont coupés à 3,0 s et basculent sur `(4.0510, 9.7679)` (`'REPLI_CAMP_YABASSI'`).
2. **Traçabilité Cloud (`AuditAcquisitionGps`) (6 pts) :** Les **4 résolutions** sont enregistrées dans `public."AuditAcquisitionGps"`.
3. **Rigueur et Défense Orale (8 pts) :** Explication de l'atténuation des signaux GNSS sous toiture métallique, du fonctionnement de `Future.timeout` et de la compensation Saga Storage.

---

## 📚 5. RESSOURCES AUTORISÉES (BILINGUES EN / FR)
* 🇬🇧 **Architecture & Docs :** **Google I/O Mobile Architecture** (*Resilient Onboarding*), **Dart `Future.timeout` & `TimeoutException` Docs** & **Flutter `geolocator` Plugin Docs**.
* 🇬🇧 **Patterns Cloud :** **Microsoft Azure Cloud Design Patterns** (*Saga & Compensating Transactions*).
* 🇫🇷 **Francophones :** **INRIA / CNAM** (*Tolérance aux Pannes & Systèmes Distribués*), **CESI / École 42** (*Capteurs Mobiles*) & **Documentation Supabase FR**.
* 🤖 **Copilote IA :** Autorisé pour la vérification syntaxique, mais toute incapacité à justifier le code entraînera l'invalidation du TP.
