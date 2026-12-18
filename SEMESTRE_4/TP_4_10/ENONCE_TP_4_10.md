# 🚀 LAB INTENSIF : TP 4.10 — LE PARACHUTAGE ZÉRO-CACHE AUTOMATISATION CI/CD
## Département : Data, IA & Edge Systems — Projet Fil Rouge Swintel (Semestre 4)
## Module associé : Module 4.3 — Durcissement, Anti-Reverse Engineering APK & CI/CD
## Durée : 4 heures cron (13h30 - 17h30) | Modalité : 100 % Individuel

---

## 🎯 1. CONTEXTE TERRAIN (LIVRAISON CONTINUE DÉTERMINISTE SANS ARTEFACTS FANTÔMES)
Les déploiements manuels depuis Google IDX exposent l'équipe à des caches Gradle obsolètes, des archives corrompues et des fuites de secrets dans les journaux de terminal. Vous devez écrire un pipeline Bash autonome en mode strict (**`set -euo pipefail`**) qui purge les anciens artefacts, vérifie la présence silencieuse des variables d'environnement, assemble l'artefact durci, l'empaquette dans **`swintel.tar.gz`** via `tar -czf`, calcule son empreinte cryptographique **`sha256sum`** et la parachute en ligne droite sur Surge (`surge . rb-swintel.surge.sh`) sans aucune action manuelle.

---

## 🛠️ 2. VOTRE MISSION D'INGÉNIERIE (PIPELINE ZÉRO-CACHE, EMPREINTE SHA-256 & AUDIT CLOUD)
Complétez `tp_4_10_starter.sh` pour automatiser de bout en bout la chaîne CI/CD :
* **`TODO 1` (Mode Strict & Purge Zéro-Cache) :** Activer `set -euo pipefail`, vérifier que `SUPABASE_URL` et `SUPABASE_ANON_KEY` sont non vides sans les afficher, et purger `build_ci/` ainsi que toute ancienne archive `swintel.tar.gz*`.
* **`TODO 2` (Build Durci, Empaquetage `tar` & Empreinte `sha256sum`) :** Générer l'artefact release durci dans `build_ci/`, le compresser en `swintel.tar.gz` et calculer son empreinte SHA-256 de 64 caractères hexadécimaux.
* **`TODO 3` (Télémétrie Cloud CI/CD) :** Publier les métadonnées de livraison (`version_release`, `archive_nom`, `empreinte_sha256`, `taille_octets`, `statut_pipeline`) dans `public."AuditDeploiementCiCd"`.

---

## 📁 3. FICHIERS MIS À DISPOSITION
* `seed_tp_4_10.sql` : Script SQL créant la table de télémétrie `public."AuditDeploiementCiCd"`.
* `tp_4_10_starter.sh` : Squelette Bash contenant les zones `TODO 1`, `TODO 2` et `TODO 3` à exécuter avec `bash tp_4_10_starter.sh`.

---

## ⚖️ 4. CRITÈRES DE RECETTE TECHNIQUE (17H15 PILE)
1. **Mode Strict & Zéro-Cache (7 pts) :** Activation de `set -euo pipefail`, purge déterministe des caches précédents et zéro fuite de secret dans `stdout`.
2. **Archive `swintel.tar.gz`, SHA-256 & Audit Cloud (7 pts) :** Archive `swintel.tar.gz` non vide, empreinte `sha256sum` exacte de 64 caractères et enregistrement confirmé (`HTTP 201`) dans `public."AuditDeploiementCiCd"`.
3. **Défense Orale & Architecture DevOps (6 pts) :** Démonstration au tableau des trois drapeaux `set -e`, `set -u` et `set -o pipefail`, de la détermination de build et de la vérification d'intégrité cryptographique.

---

## 📚 5. RESSOURCES AUTORISÉES (BILINGUES EN / FR)
* 🇬🇧 **Documentation & Standards :** **GNU Bash Reference Manual** (*The Set Builtin `set -euo pipefail`*), **NIST FIPS 180-4** (*Secure Hash Standard — SHA-256*) & **Flutter Build & Release Docs**.
* 🇫🇷 **Francophones :** **ANSSI** (*Bonnes pratiques d'automatisation CI/CD et contrôle d'intégrité des livrables*).
