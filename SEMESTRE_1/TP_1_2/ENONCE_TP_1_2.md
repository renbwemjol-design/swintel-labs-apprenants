# 🔬 LAB INTENSIF : TP 1.2 — LA SOUTE DE SECOURS (CACHE OFFLINE & SYNC)
## Département : Data, IA & Edge Systems — Projet Fil Rouge Swintel
## Module associé : Module 1.3 — Architecture des Terminaux Mobiles de Collecte (Flutter Foundations)
## Durée : 4 heures cron (13h30 - 17h30) | Modalité : 100 % Individuel

---

## 🎯 1. CONTEXTE TERRAIN (COUPURE RÉSEAU AU COMPTOIR DE CAMP YABASSI)
Dans `lib/creer_alerte.dart`, lorsque le gérant **G1** (*Ets Kamga*, `telephone = '699112233'`, Camp Yabassi `4.0511, 9.7085`) dicte son alerte vocale (*« Amortisseur de Range Rover 2010 »*, encodée en `AudioEncoder.aacLc` 16 kHz / 32 kbps) et appuie sur **« PROPULSER AUX RADARS »**, la méthode `_propulserAlerteEnFlotte()` échoue dans le bloc `catch` si le signal 4G tombe brutalement au marché. Résultat actuel : la dictée vocale du client est perdue.

---

## 🛠️ 2. VOTRE MISSION D'INGÉNIERIE (PATRON *STORE-AND-FORWARD*)
Implémentez une **Soute de Secours** locale dans `tp_1_2_starter.dart` pour rendre la propulsion d'alerte 100 % insensible aux coupures réseau.

### Étape 1 : Initialisation Supabase & Extraction Binaire (`TODO 1`)
* Exécutez `seed_tp_1_2.sql` dans le *SQL Editor* de votre projet Supabase de test (`banc-essai-jour-X`) pour déployer `public."Magasins"` (avec le magasin de **G1**) et `public."Alertes"`.
* Dans `tp_1_2_starter.dart`, lisez les octets bruts (`Uint8List`) du flux audio AAC capturé et encodez-les en Base64 pour la persistance locale.

### Étape 2 : Mise en Soute Locale sur Coupure Réseau (`TODO 2`)
* Dans le bloc `catch` de `_propulserAlerteEnFlotte()`, lorsque l'envoi vers Supabase échoue (`reseauDisponible == false`), sauvegardez un enregistrement JSON dans le fichier local `soute_alertes.json` contenant : `demandeur_id`, `type_flux` (`'COMPTOIR'`), `audio_base64`, `lat`, `lng`, `marque_concernee`, `piece_concernee` et `statut_sync: 'EN_ATTENTE'`.

### Étape 3 : Synchronisation Automatique & Purge au Retour du Signal (`TODO 3`)
* Écrivez la fonction `synchroniserSouteVersCloud()` qui lit `soute_alertes.json`, envoie chaque alerte en attente vers l'API REST PostgREST de Supabase (`/rest/v1/Alertes`), puis vide la soute locale uniquement après confirmation HTTP `201 Created`.

---

## 📁 3. FICHIERS MIS À DISPOSITION
* `seed_tp_1_2.sql` : Script SQL créant `public."Magasins"` (avec le magasin de **G1** `Ets Kamga` à Camp Yabassi) et `public."Alertes"`.
* `tp_1_2_starter.dart` : Squelette Dart reproduisant la logique de `lib/creer_alerte.dart` avec les zones `TODO 1 / 2 / 3` à compléter.

---

## ⚖️ 4. CRITÈRES DE RECETTE TECHNIQUE (17H15 PILE)
Lors du passage du Coach Technique sur votre poste, votre travail sera évalué selon le barème officiel (`SWINTEL_EVALUATION.md`) :
1. **Mise en Soute Hors-Ligne (6 pts) :** Lors de la simulation d'une coupure réseau, aucune donnée n'est perdue et `soute_alertes.json` contient l'audio Base64, le GPS de **G1** et `type_flux = 'COMPTOIR'`.
2. **Synchronisation Cloud & Purge (6 pts) :** Au retour du réseau, la ligne apparaît réellement dans la table `public."Alertes"` de Supabase (vérifiable via *Table Editor* ou *SQL Editor*) et `soute_alertes.json` est vidé (`[]`).
3. **Rigueur et Défense orale (8 pts) :** Capacité à justifier les paramètres audio (`sampleRate: 16000`, `bitRate: 32000`), la gestion `try/catch` et la garantie d'idempotence (*Store-and-Forward*).

---

## 📚 5. RESSOURCES AUTORISÉES (BILINGUES EN / FR)
* 🇬🇧 **Architecture Mobile & Offline-First :** **Harvard CS50M** (*Mobile App Development*), **Flutter Official Docs** (*Asynchronous Programming: Futures, async, await* & *File I/O `dart:io`*) & **Manning** (*Flutter in Action*).
* 🇬🇧 **API & Persistance :** **Supabase Official Docs** (*PostgREST Insert API*) & **Dart Core Docs** (`dart:convert`, `dart:typed_data`).
* 🇫🇷 **Références Francophones :** **Documentation Flutter FR** (*Programmation asynchrone et gestion des fichiers locaux*), **MDN Web Docs FR** (*Encodage Audio AAC & Requêtes HTTP POST*) & **Guides Architecture Offline-First**.
* 🤖 **Copilote IA :** Autorisé pour la vérification syntaxique, mais toute incapacité à justifier le code généré entraînera l'invalidation du TP.
