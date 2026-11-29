# 🔬 LAB INTENSIF : TP 1.3 — LA SENTINELLE D'AMORÇAGE (OTP & SESSION LOCALE)
## Département : Data, IA & Edge Systems — Projet Fil Rouge Swintel
## Module associé : Module 1.4 — Persistance d'État Locale & Cycle de Vie Mobile
## Durée : 4 heures cron (13h30 - 17h30) | Modalité : 100 % Individuel

---

## 🎯 1. CONTEXTE TERRAIN (SAS D'AMORÇAGE `lib/main.dart`)
Dans `lib/main.dart`, la méthode `_verifierSessionLocaleGoudron()` lit `prefs.getString('telephone_gerant')` dans la mémoire flash du téléphone. Si aucune session locale n'est trouvée, l'application bascule vers l'enrôlement. Actuellement, n'importe qui pourrait saisir le numéro de téléphone d'un autre gérant du marché de Camp Yabassi sans preuve de possession de la ligne.

---

## 🛠️ 2. VOTRE MISSION D'INGÉNIERIE (SENTINELLE OTP)
Implémentez un intercepteur de sécurité dans `tp_1_3_starter.dart` qui exige une validation OTP à 6 chiffres avant d'écrire la session locale (`session_locale.json`).

### Étape 1 : Génération & Envoi du Code OTP (`TODO 1`)
* Exécutez `seed_tp_1_3.sql` dans votre projet bac à sable Supabase pour créer `public."OtpSessions"`.
* Dans `tp_1_3_starter.dart`, générez un code aléatoire cryptographiquement sûr à 6 chiffres (`Random.secure().nextInt(900000) + 100000`) et insérez-le dans `public."OtpSessions"` avec une expiration à `+5 minutes`.

### Étape 2 : Vérification Atomique & Verrouillage (`TODO 2`)
* Interrogez `public."OtpSessions"` pour vérifier que le code saisi correspond au numéro de téléphone, n'est pas encore utilisé (`verifie = false`) et n'est pas expiré (`expire_le > now()`).

### Étape 3 : Écriture de la Session Locale (`TODO 3`)
* Uniquement si l'OTP est valide, marquez `verifie = true` en base et écrivez `telephone_gerant` et `nom_magasin` dans `session_locale.json`.

---

## 📁 3. FICHIERS MIS À DISPOSITION
* `seed_tp_1_3.sql` : Script SQL créant `public."OtpSessions"` et `public."Magasins"` dans votre bac à sable Supabase.
* `tp_1_3_starter.dart` : Squelette Dart du sas d'amorçage avec les zones `TODO 1 / 2 / 3` à compléter.

---

## ⚖️ 4. CRITÈRES DE RECETTE TECHNIQUE (17H15 PILE)
1. **Génération & Expiration OTP (6 pts) :** Le code OTP est enregistré dans `public."OtpSessions"` et tout code erroné ou expiré est rejeté.
2. **Verrouillage Session Locale (6 pts) :** `session_locale.json` n'est créé qu'après validation réussie de l'OTP et passage de `verifie = true` en base.
3. **Rigueur et Défense orale (8 pts) :** Explication de `Random.secure()`, du TTL de 5 minutes et de la prévention de l'usurpation de session.

---

## 📚 5. RESSOURCES AUTORISÉES (BILINGUES EN / FR)
* 🇬🇧 **Persistance & Sécurité OTP :** **Flutter Official Docs** (`shared_preferences`) & **OWASP MASVS** (*Authentication and Session Management*).
* 🇫🇷 **Références Francophones :** **Documentation Flutter FR** (*Persistance locale*), **MDN Web Docs FR** (*Authentification OTP*) & **Dart Core (`dart:math` `Random.secure`)**.
