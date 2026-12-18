# 🔬 LAB INTENSIF : TP 1.4 — LE TRACEUR DE GOUDRON (GEOFENCING MULTI-HUBS CEMAC)
## Département : Data, IA & Edge Systems — Projet Fil Rouge Swintel
## Module associé : Module 1.5 — Capture des Capteurs Matériels & Permissions Critiques
## Durée : 4 heures cron (13h30 - 17h30) | Modalité : 100 % Individuel

---

## 🎯 1. CONTEXTE TERRAIN (`lib/ecran_enregistrement.dart` & EXPANSION CEMAC)
Dans `lib/ecran_enregistrement.dart`, les coordonnées GPS étaient initialement figées (`lat: 4.0494, lng: 9.7042`). Avec le capteur réel `Geolocator`, une puce mal initialisée peut renvoyer `(0.0, 0.0)` ou une position aberrante. Par ailleurs, **SWINTEL** s'étend au-delà de Camp Yabassi vers Bonabéri, Yassa, Edéa, Yaoundé, Bafoussam et toute la zone CEMAC (Libreville, Malabo).

---

## 🛠️ 2. VOTRE MISSION D'INGÉNIERIE (GEOFENCING MULTI-HUBS 25 KM)
Implémentez le contrôle géométrique dans `tp_1_4_starter.dart` pour autoriser uniquement les magasins situés dans un rayon de **25 km** autour d'au moins un Hub actif de `public."HubsRegionaux"`.

### Étape 1 : Déploiement des Hubs CEMAC & Formule de Haversine (`TODO 1`)
* Exécutez `seed_tp_1_4.sql` dans votre projet bac à sable Supabase (`banc-essai-jour-3`) pour créer `public."HubsRegionaux"` et `public."Magasins"`.
* Dans `tp_1_4_starter.dart`, implémentez `calculerDistanceHaversine(lat1, lng1, lat2, lng2)` (en kilomètres, avec conversion degrés $\rightarrow$ radians).

### Étape 2 : Validation Multi-Hubs (`TODO 2`)
* Récupérez la liste des Hubs actifs depuis l'API REST Supabase (`/rest/v1/HubsRegionaux?actif=eq.true`) et vérifiez si la distance au Hub le plus proche est $\leq 25.0\text{ km}$. Sinon, levez une `Exception("Hors zone couverte")`.

### Étape 3 : Enrôlement Conditionnel (`TODO 3`)
* Si et seulement si la position est validée, insérez le nouveau magasin dans `public."Magasins"` via `POST /rest/v1/Magasins`.

---

## 📁 3. FICHIERS MIS À DISPOSITION
* `seed_tp_1_4.sql` : Script SQL créant `public."HubsRegionaux"` (Douala/Camp Yabassi, Edéa, Yaoundé, Bafoussam, Libreville, Malabo) et `public."Magasins"`.
* `tp_1_4_starter.dart` : Squelette Dart d'enrôlement géospatial avec les zones `TODO 1 / 2 / 3` à compléter.

---

## ⚖️ 4. CRITÈRES DE RECETTE TECHNIQUE (17H15 PILE)
1. **Précision Haversine & Multi-Hubs (6 pts) :** Accepte les positions à $\leq 25\text{ km}$ d'un Hub CEMAC actif (ex. Bonabéri, Yassa, Yaoundé) et rejette une coordonnée aberrante (`(0.0, 0.0)` ou hors périmètre).
2. **Enrôlement Conditionnel Cloud (6 pts) :** Seuls les magasins validés apparaissent dans `public."Magasins"`.
3. **Rigueur et Défense orale (8 pts) :** Démonstration trigonométrique de Haversine et justification de l'architecture extensible Multi-Hubs.

---

## 📚 5. RESSOURCES AUTORISÉES (BILINGUES EN / FR)
* 🇬🇧 **Géodésie & Capteurs Mobiles :** **MIT OpenCourseWare** (*Spherical Trigonometry & Geodesy*), **Stanford CS193p / Harvard CS50M** (*Location Services & Runtime Permissions*) & **Flutter Official Docs** (`geolocator`).
* 🇫🇷 **Références Francophones :** **IGN France (Géodésie)** (*Formule de Haversine sur la sphère*), **Documentation Flutter FR** (*Capteurs GPS*) & **CESI France / École 42** (*Architecture Paramétrable*).
