# 🔬 LAB INTENSIF : TP 1.5 — LE RÉDUCTEUR ÉNERGÉTIQUE DE FICHIERS
## Département : Data, IA & Edge Systems — Projet Fil Rouge Swintel
## Module associé : Module 1.6 — Pipelines d'Ingestion Hybrides (Binaire & Relationnel)
## Durée : 4 heures cron (13h30 - 17h30) | Modalité : 100 % Individuel

---

## 🎯 1. CONTEXTE TERRAIN (`lib/ecran_enregistrement.dart`)
Lors de l'enrôlement d'un nouveau comptoir dans `lib/ecran_enregistrement.dart`, la photo de la devanture peut peser plus de **3.5 Mo** sur certains téléphones récents, ce qui ralentit l'upload 3G/4G au marché de Camp Yabassi. De plus, si l'insertion dans `public."Magasins"` échoue après l'upload, l'image devient un fichier orphelin dans le bucket.

---

## 🛠️ 2. VOTRE MISSION D'INGÉNIERIE (COMPRESSION ADAPTATIVE & ROLLBACK)
Implémentez le réducteur énergétique dans `tp_1_5_starter.dart` pour optimiser chaque photo de façade avant son enrôlement cloud.

### Étape 1 : Détection de Seuil (`> 2 Mo`) & Réduction sous `200 Ko` (`TODO 1`)
* Écrivez `reduireFluxSiLourd(Uint8List fluxBrut)` : si `fluxBrut.lengthInBytes > 2 * 1024 * 1024`, réduisez sa taille sous **200 Ko** (`< 204 800` octets) ; sinon, conservez-le tel quel.

### Étape 2 : Nommage Anti-Collision & Ingestion Hybride (`TODO 2`)
* Générez une clé horodatée unique `public/facade_${tel}_${DateTime.now().millisecondsSinceEpoch}.jpg` et insérez le magasin dans `public."Magasins"` (`POST /rest/v1/Magasins`).

### Étape 3 : Compensation Anti-Orphelins (`TODO 3`)
* Si l'insertion SQL échoue (ex. doublon de téléphone), déclenchez le rollbackStorage (`storageSimulation.remove(cleCloud)`) afin qu'aucun fichier orphelin ne subsiste.

---

## 📁 3. FICHIERS MIS À DISPOSITION
* `seed_tp_1_5.sql` : Script SQL initialisant `public."Magasins"` avec contrainte `UNIQUE(telephone)` dans votre bac à sable Supabase.
* `tp_1_5_starter.dart` : Squelette Dart du pipeline hybride avec les zones `TODO 1 / 2 / 3` à compléter.

---

## ⚖️ 4. CRITÈRES DE RECETTE TECHNIQUE (17H15 PILE)
1. **Réduction Adaptative (`> 2 Mo -> < 200 Ko`) (6 pts) :** Un flux de `3.5 Mo` est compressé sous `200 Ko` tandis qu'un flux de `180 Ko` reste intact.
2. **Ingestion Hybride & Rollback Anti-Orphelins (6 pts) :** En cas de doublon téléphone (`HTTP 409`), le rollback supprime la clé cloud de la mémoire Storage.
3. **Rigueur et Défense orale (8 pts) :** Justification du seuil `2 Mo`, de `uploadBinary` et du patron de compensation transactionnelle.

---

## 📚 5. RESSOURCES AUTORISÉES (BILINGUES EN / FR)
* 🇬🇧 **Pipelines Médias & Transactions :** **MIT OpenCourseWare 6.033** (*Distributed Storage Consistency*), **O'Reilly** (*Designing Data-Intensive Applications*) & **Supabase Storage Official Docs** (`uploadBinary`).
* 🇫🇷 **Références Francophones :** **Documentation Flutter FR** (*Flux binaires `Uint8List`*), **CESI France / École 42** (*Éco-conception Logicielle*) & **MDN Web Docs FR** (*Codes HTTP 201 / 409*).
