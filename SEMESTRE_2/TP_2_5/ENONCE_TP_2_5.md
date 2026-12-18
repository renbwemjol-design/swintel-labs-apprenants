# 🔬 LAB INTENSIF : TP 2.5 — LE « SABRAGE DES COLONNES FANTÔMES »
## Département : Data, IA & Edge Systems — Projet Fil Rouge Swintel (Semestre 2)
## Module associé : Module 2.4 — Vitesse d'Exécution et Indexation Avancée (Semaine 8)
## Durée : 4 heures cron (13h30 - 17h30) | Modalité : 100 % Individuel

---

## 🎯 1. CONTEXTE TERRAIN (CENTRE DE CONTRÔLE ADMIN, DOUALA)
Dans `lib/ecran_admin.dart`, la fonction `_recupererTouteLaFlotte()` exécute `_supabase.from('Magasins').select('*').order('nom', ascending: true)`. Ce sélecteur universel rapatrie les URLs photos lourdes (`image_url`), les adresses complètes et les métadonnées internes sur les **35 magasins**, alors que l'interface n'affiche que 9 colonnes précises. Vous devez sabrer ces colonnes fantômes pour diviser par plus de deux le poids JSON transmis sur le réseau mobile.

---

## 🛠️ 2. VOTRE MISSION D'INGÉNIERIE (SQL SELECTIVE PROJECTION)
Vous devez auditer le poids JSON de `public."MagasinsAdmin_Test"` (35 boutiques) avant et après projection sélective dans le SQL Editor de Supabase.

### Étape 1 : Injection des 35 Magasins
1. Ouvrez le **SQL Editor** de votre projet Supabase et exécutez `seed_tp_2_5.sql`.
2. Ouvrez `tp_2_5_starter.sql` et repérez les 3 zones `TODO`.

### Étape 2 : Mesure Avant/Après & Projection Chirurgicale (`TODO 1` & `TODO 2`)
* **`TODO 1` (Mesure Payload `SELECT *`) :** Calculer via `octet_length(json_agg(t)::text)` le poids total en octets renvoyé par `SELECT * FROM public."MagasinsAdmin_Test" ORDER BY nom ASC`.
* **`TODO 2` (Projection Sélective des 9 Colonnes UI) :** Écrire la requête optimisée sélectionnant uniquement `id, nom, telephone, audio_url, statut, lat, lng, specialite_marque, specialite_type` triée par `nom ASC`.

### Étape 3 : Preuve de Réduction > 50 % du Poids JSON (`TODO 3`)
Écrivez la requête comparative calculant `octets_avant_select_etoile`, `octets_apres_projection` et `gain_pourcent` (strictement supérieur à **50 %**).

---

## 📁 3. FICHIERS MIS À DISPOSITION
* `seed_tp_2_5.sql` : Script SQL générant 35 magasins complets dans `public."MagasinsAdmin_Test"`.
* `tp_2_5_starter.sql` : Squelette SQL contenant les 3 zones `TODO` à compléter et exécuter dans Supabase.

---

## ⚖️ 4. CRITÈRES DE RECETTE TECHNIQUE (17H15 PILE)
1. **Alignement UI Sans Régression (6 pts) :** Les 9 colonnes affichées dans `lib/ecran_admin.dart` sont toutes présentes (`id`, `nom`, `telephone`, `audio_url`, `statut`, `lat`, `lng`, `specialite_marque`, `specialite_type`).
2. **Preuve de Réduction JSON > 50 % (6 pts) :** La mesure SQL prouve une chute de **> 50 %** du volume JSON transféré.
3. **Rigueur et Défense Orale (8 pts) :** Explication du coût de sérialisation/désérialisation mobile de `SELECT *` et de la maintenance des projections nommées.

---

## 📚 5. RESSOURCES AUTORISÉES (BILINGUES EN / FR)
* 🇬🇧 **Universités & Livres :** **Stanford CS193** (*Database Tuning and Performance*), **CMU 15-415** (*Database Applications*) & **Markus Winand** (*SQL Performance Explained*).
* 🇬🇧 **Docs :** **PostgreSQL Official Docs** (`json_agg`, `octet_length`) & **Supabase PostgREST Select Projections**.
* 🇫🇷 **Francophones :** **INRIA / CNAM** (*Optimisation des Requêtes et Échanges Client-Serveur*) & **Documentation PostgreSQL FR**.
* 🤖 **Copilote IA :** Autorisé pour la vérification syntaxique, mais toute incapacité à justifier le gain réseau entraînera l'invalidation du TP.
