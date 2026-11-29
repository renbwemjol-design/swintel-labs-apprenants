# 🔬 LAB INTENSIF : TP 1.6 — LA PORTE SACRÉE DE L'ADMIN (EASTER EGG & PIN SÉCURISÉ)
## Département : Data, IA & Edge Systems — Projet Fil Rouge Swintel
## Module associé : Module 1.7 — Principes de l'Axe de Sécurité par Dissimulation
## Durée : 4 heures cron (13h30 - 17h30) | Modalité : 100 % Individuel

---

## 🎯 1. CONTEXTE TERRAIN (`lib/dashboard.dart` & `lib/ecran_admin.dart`)
Dans `lib/dashboard.dart`, un appui long (`onLongPress`) sur le titre **« Réseau Pièces »** ouvre directement l'écran d'administration `EcranAdminScreen`. Si un gérant ou un client découvre cette astuce gestuelle par hasard sur le marché de Camp Yabassi, il peut certifier ou suspendre des magasins sans autorisation.

---

## 🛠️ 2. VOTRE MISSION D'INGÉNIERIE (PORTE SACRÉE & ANTI-BRUTE-FORCE)
Implémentez l'intercepteur de sécurité dans `tp_1_6_starter.dart` pour exiger un code PIN à 4 chiffres vérifié par empreinte salée avant d'ouvrir `EcranAdminScreen`.

### Étape 1 : Déploiement de la Configuration Admin & Audit (`TODO 1`)
* Exécutez `seed_tp_1_6.sql` dans votre projet bac à sable Supabase (`banc-essai-jour-3`) pour créer `public."AdminConfig"` et `public."AuditAccesAdmin"`.
* Implémentez la fonction d'empreinte salée `calculerEmpreintePin(String salt, String pin)` sans jamais stocker le PIN en clair dans le code.

### Étape 2 : Verrou Anti-Brute-Force (`TODO 2`)
* Limitez les tentatives consécutives à **3 essais maximum** (`tentativesEchouees >= 3`). Au-delà, verrouillez immédiatement l'accès (`PORTE VERROUILLÉE`) même si le bon PIN est saisi ensuite.

### Étape 3 : Journalisation Cloud (`TODO 3`)
* Enregistrez chaque tentative (autorisée, refusée ou verrouillée) dans `public."AuditAccesAdmin"` via `POST /rest/v1/AuditAccesAdmin`.

---

## 📁 3. FICHIERS MIS À DISPOSITION
* `seed_tp_1_6.sql` : Script SQL créant `public."AdminConfig"` (avec le sel et l'empreinte du PIN CTO) et `public."AuditAccesAdmin"`.
* `tp_1_6_starter.dart` : Squelette Dart de l'intercepteur admin avec les zones `TODO 1 / 2 / 3` à compléter.

---

## ⚖️ 4. CRITÈRES DE RECETTE TECHNIQUE (17H15 PILE)
1. **Empreinte Salée & Anti-Brute-Force (6 pts) :** Rejette les faux PIN, verrouille la porte après 3 échecs consécutifs et valide le bon PIN avant verrouillage.
2. **Traçabilité Cloud (`AuditAccesAdmin`) (6 pts) :** Chaque tentative est horodatée et enregistrée dans `public."AuditAccesAdmin"`.
3. **Rigueur et Défense orale (8 pts) :** Explication du principe de Kerckhoffs, du salage cryptographique et de la protection contre le brute-force.

---

## 📚 5. RESSOURCES AUTORISÉES (BILINGUES EN / FR)
* 🇬🇧 **Sécurité Mobile & Cryptographie :** **Stanford CS253** (*Web & Mobile Security*), **MIT OpenCourseWare 6.858** (*Computer Systems Security*) & **OWASP MASVS** (*Authentication & Hardening*).
* 🇫🇷 **Références Francophones :** **ANSSI (France)** (*Recommandations relatives aux mots de passe et fonctions de hachage*), **CESI France / École 42** (*Défense en Profondeur*) & **Documentation Flutter FR** (`GestureDetector`).
