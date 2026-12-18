# 🛡️ LAB INTENSIF : TP 4.2 — LE SABRAGE DES HACKERS ET DURCISSEMENT GRADLE
## Département : Data, IA & Edge Systems — Projet Fil Rouge Swintel (Semestre 4)
## Module associé : Module 4.3 — Durcissement, Anti-Reverse Engineering APK & CI/CD
## Durée : 4 heures cron (13h30 - 17h30) | Modalité : 100 % Individuel

---

## 🎯 1. CONTEXTE TERRAIN (AUTOPSIE DES SECRETS DANS `lib/main.dart` & `.RODATA`)
Lorsqu'une APK Flutter est compilée sans obfuscation ni extraction des variables d'environnement, le segment `.rodata` de `libapp.so` conserve en clair les jetons JWT (`eyJhbGci...`), les URLs et les noms de classes métier (`SwintelRadarGate`, `MoteurCourtageScreen`). Vous devez concevoir un auditeur Red-Team / Blue-Team capable d'extraire les failles de l'artefact `v1.0-debug-vulnerable`, puis de certifier la conformité OWASP MASVS (`0` fuite) de l'artefact durci `v1.0-release-durci` (`--obfuscate --split-debug-info` + `--dart-define`).

---

## 🛠️ 2. VOTRE MISSION D'INGÉNIERIE (SCANNER STATIQUE & AUDIT CLOUD OWASP)
Complétez `tp_4_2_starter.ts` (Deno / TypeScript) pour automatiser l'audit binaire et manifeste :
* **`TODO 1` (Détecteur Red-Team `.rodata` & `AndroidManifest.xml`) :** Implémenter `auditerArtefact(rodata: string, manifest: string)` détectant 5 signatures critiques : jeton JWT (`eyJ`), nom de classe non obfusqué (`SwintelRadarGate`), `debuggable="true"`, `allowBackup="true"` et `usesCleartextTraffic="true"`.
* **`TODO 2` (Validation Comparative Vulnérable vs Durci) :** Auditer les deux artefacts de `public."ArtefactsBuildSwintel"` et calculer le `score_owasp_pct` (`(5 - fuites) / 5 * 100`).
* **`TODO 3` (Certification Cloud) :** Enregistrer les rapports d'audit dans `public."AuditSecuriteApk"` (`CRITIQUE_REJETE` vs `CERTIFIE_PRODUCTION`).

---

## 📁 3. FICHIERS MIS À DISPOSITION
* `seed_tp_4_2.sql` : Script SQL créant `public."ArtefactsBuildSwintel"` (2 builds : vulnérable et durci) et `public."AuditSecuriteApk"`.
* `tp_4_2_starter.ts` : Squelette Deno/TypeScript autonome contenant les zones `TODO 1`, `TODO 2` et `TODO 3` à exécuter avec `deno run --allow-net --allow-env`.

---

## ⚖️ 4. CRITÈRES DE RECETTE TECHNIQUE (17H15 PILE)
1. **Détection Red-Team Complète (7 pts) :** Les **5 vulnérabilités** de `v1.0-debug-vulnerable` sont interceptées (`score_owasp_pct = 0 %`, verdict `CRITIQUE_REJETE`).
2. **Certification Blue-Team & Audit Cloud (7 pts) :** L'artefact `v1.0-release-durci` obtient **`0` fuite** (`score_owasp_pct = 100 %`, verdict `CERTIFIE_PRODUCTION`) et les 2 rapports sont insérés dans `public."AuditSecuriteApk"`.
3. **Défense Orale & Architecture AST/R8 (6 pts) :** Explication au tableau de la section `.rodata` de `libapp.so`, de l'obfuscation `--obfuscate --split-debug-info` et de l'isolation des secrets via `--dart-define` et **Supabase Vault**.

---

## 📚 5. RESSOURCES AUTORISÉES (BILINGUES EN / FR)
* 🇬🇧 **Sécurité Mobile & Docs :** **OWASP Mobile Application Security Verification Standard (MASVS & MASTG)**, **Carnegie Mellon University 18-730** (*Binary Analysis & Hardening*) & **Flutter Official Docs** (*Obfuscating Dart code*).
* 🇫🇷 **Francophones :** **ANSSI** (*Recommandations de sécurité relatives au développement d'applications mobiles Android*) & **Documentation Flutter / Android FR** (*Durcissement Gradle R8 et gestion des secrets*).
