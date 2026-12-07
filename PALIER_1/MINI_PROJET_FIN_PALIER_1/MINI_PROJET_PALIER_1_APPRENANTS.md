# 🏗️ MINI-PROJET DE FIN DE PALIER 1 (SEMAINES 9 À 12 — 1 MOIS)
## Titre : « L'Infrastructure d'Enrôlement Multimédia Éco-Efficiente (Flotte Swintel 35 Magasins) »
## Département : Data, IA & Edge Systems — Projet Fil Rouge Swintel (Douala, Zone CEMAC)
## Modalité : Binômes d'Ingénieurs (140h sur 4 semaines) | Direction Scientifique : Major RJ

---

## 🎯 1. CAHIER DES CHARGES INDUSTRIEL (MARCHÉ DE CAMP YABASSI)
Vous êtes mandatés comme binôme d'ingénieurs Data & Edge Systems pour déployer l'infrastructure complète d'enrôlement et de collecte terrain d'une flotte pilote de **35 magasins de pièces détachées automobiles** à Camp Yabassi (Douala).

### Contraintes Opérationnelles du Terrain
* **Réseau mobile intermittent (3G/4G instable) :** Aucune donnée saisie ne doit être perdue en cas de coupure réseau ou de signal GPS faible sous toiture métallique.
* **Budget Cloud & Bande Passante maîtrisé :** Toute photo de façade dépasse rarement 500 Ko, tout audio respecte `audio/m4a` (< 5 Mo), et les lectures utilisent des projections chirurgicales.
* **Intégrité et Auditabilité Totale :** Zéro doublon de numéro E.164 (`2376XXXXXXXX`), zéro fichier orphelin dans Storage, et traçabilité complète des insertions par triggers SQL.

---

## ⚙️ 2. EXIGENCES TECHNIQUES DES 4 BRIQUES DU SYSTÈME

### Brique A — Modèle Relationnel PostgreSQL & Audit (`Modules 1.1, 1.2, 1.12`)
* Déployer les tables normalisées **3NF** `public."Magasins"`, `public."Alertes"`, `public."BonusCourtage"`, `public."ReponsesAlertes"` et la table d'audit `public."Logs_Propulsion"`.
* Poser une contrainte `UNIQUE` et `CHECK (telephone ~ '^2376[0-9]{8}$')` sur `public."Magasins"` ainsi qu'un trigger PL/pgSQL `AFTER INSERT ON public."Alertes"` alimentant automatiquement `public."Logs_Propulsion"`.

### Brique B — Cloisonnement Storage & Hygiène Binaire (`Modules 1.6, 1.11`)
* Créer deux compartiments dédiés : `photos_magasins` (JPEG/WebP, compression `imageQuality: 50`, plafond **2 Mo**) et `audios_recrutement` (strictement `audio/m4a`, plafond **5 Mo**).
* Générer des chemins déterministes anti-collision (`public/facade_<E164>_<timestamp>.jpg`) et implémenter le nettoyage compensatoire (`storage.remove`) en cas d'échec d'insertion SQL.

### Brique C — Soute Hors-Ligne, Capteurs & Résilience Mobile (`Modules 1.3, 1.4, 1.5, 1.15`)
* Persistance de session via `SharedPreferences` (`swintel_role`, `telephone_local`, `nom_magasin_local`) avec distinction Gérant vs Prospecteur.
* Capture GPS bornée (`timeLimit: Duration(seconds: 3)`) avec repli automatique sur Camp Yabassi (`4.0510, 9.7679`), contrôle périmétrique $\le 25\text{ km}$, et soute locale de secours en cas de coupure réseau.

### Brique D — Extraction Chirurgicale & Ergonomie Terrain (`Modules 1.7, 1.8, 1.9, 1.10, 1.13, 1.14`)
* Normalisation RegEx ITU-T E.164 (`^2376\d{8}$`), interface bilingue FR/EN sans overflow sur écran compact, fermeture étanche des flux (`dispose()`), accès admin protégé par PIN, et requêtes bornées `.limit(1).maybeSingle()`.

---

## 📅 3. FEUILLE DE ROUTE EN 4 JALONS (SEMAINES 9 À 12)
* **Semaine 9 (Jalon 1 — Fondation Cloud) :** Déploiement du schéma 3NF, contraintes `CHECK`/`UNIQUE`, triggers PL/pgSQL et politiques Storage.
* **Semaine 10 (Jalon 2 — Terminal d'Enrôlement & Capteurs) :** Compression photo, amortisseur GPS 3 s, normalisation RegEx E.164 et double workflow Gérant/Agent.
* **Semaine 11 (Jalon 3 — Mode Hors-Ligne & Synchronisation) :** Soute locale SQLite/Hive, file d'attente de synchronisation automatique et nettoyage compensatoire Saga.
* **Semaine 12 (Jalon 4 — Charge 35 Magasins & Soutenance) :** Simulation d'enrôlement de **35 boutiques** (incluant 5 cas dégradés : coupure réseau, GPS bloqué, numéro invalide) et soutenance devant le jury.

---

## ⚖️ 4. GRILLE DE RECETTE INDUSTRIELLE & BARÈME (100 POINTS)

| Critère d'Évaluation | Compétences Auditées | Points |
| :--- | :--- | :---: |
| **1. Intégrité SQL & Auditabilité** | Schéma 3NF, `UNIQUE`, `CHECK` E.164, Trigger `Logs_Propulsion` sans faille | **20 pts** |
| **2. Hygiène Storage & Pattern Saga** | Validation MIME/taille, chemins uniques, rollback `storage.remove` zéro orphelin | **20 pts** |
| **3. Résilience Réseau & Capteurs** | Soute hors-ligne fonctionnelle, amortisseur GPS 3 s (`4.0510, 9.7679`), zéro freeze | **20 pts** |
| **4. Performance & Sécurité Mobile** | `.maybeSingle()` (> 60 % gain), RegEx E.164, `dispose()`, PIN Admin, UI responsive FR/EN | **20 pts** |
| **5. Soutenance & Charge 35 Boutiques** | Démonstration live 35 fiches + 5 scénarios de panne + défense mathématique au tableau | **20 pts** |

---

## 📦 5. LIVRABLES OBLIGATOIRES SUR LE DÉPÔT GIT DU BINÔME
1. `sql/schema_swintel_palier1.sql` : Script complet idempotent (tables, contraintes, triggers).
2. `lib/` : Code source Flutter commenté et propre (`flutter analyze` = 0 erreur).
3. `test/benchmark_35_magasins.dart` : Script de preuve automatisé validant les 35 enrôlements et les 5 scénarios dégradés.
4. `RAPPORT_ARCHITECTURE_BINOME.md` : Schéma d'architecture, bilan métrique (octets économisés, latence GPS) et répartition des tâches.
