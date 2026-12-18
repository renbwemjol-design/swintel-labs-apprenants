# 🔬 LAB INTENSIF : TP 1.12 — LE « DÉCAPAGE CHIRURGICAL DE NUMÉROS »
## Département : Data, IA & Edge Systems — Projet Fil Rouge Swintel
## Module associé : Module 1.14 — Normalisation et Standardisation des Identifiants (Data Cleansing & RegEx)
## Durée : 4 heures cron (13h30 - 17h30) | Modalité : 100 % Individuel

---

## 🎯 1. CONTEXTE TERRAIN (APPELS WHATSAPP, MARCHÉ DE CAMP YABASSI)
Dans `lib/moteur_courtage.dart`, la fonction `_appelerMagasin()` ouvre WhatsApp (`whatsapp://send?phone=...`) pour conclure la vente. Sur le terrain, les prospecteurs saisissent les numéros sous toutes les formes (`+237 6 99-12-34-56`, `00237 (677) 88.99.00`, `655 44 33 22`, ou des numéros tronqués/étrangers). Un seul caractère parasite ou un double préfixe `23700237...` fait échouer la mise en relation.

---

## 🛠️ 2. VOTRE MISSION D'INGÉNIERIE
Vous devez concevoir en Dart un moteur de normalisation **ITU-T E.164 Cameroun** à **12 chiffres** (`2376XXXXXXXX`) et auditer l'annuaire terrain enregistré dans Supabase.

### Étape 1 : Déploiement Cloud & Injection de l'Annuaire Brut
1. Ouvrez votre projet Supabase et exécutez `seed_tp_1_12.sql` dans le **SQL Editor**.
2. Vérifiez que `SUPABASE_URL` et `SUPABASE_ANON_KEY` sont actives dans votre terminal, puis ouvrez `tp_1_12_starter.dart`.

### Étape 2 : Décapage RegEx & Validation E.164 (`TODO 1` & `TODO 2`)
* **`TODO 1` (`decapageNumeroCameroun`) :**
  1. Supprimer tous les caractères non numériques via `RegExp(r'\D')`.
  2. Retirer l'éventuel préfixe international `'00'` en tête (`replaceFirst(RegExp(r'^00'), '')`).
  3. Si la chaîne contient **9 chiffres** et commence par `'6'`, préfixer par `'237'`.
  4. Vérifier que le résultat respecte strictement `^2376\d{8}$` (12 chiffres) ; sinon retourner `null`.
* **`TODO 2` (`genererLienWhatsAppSecurise`) :** Construire `"https://wa.me{Uri.encodeComponent(message)}"` si valide, sinon `null`.

### Étape 3 : Assainissement Cloud & Quarantaine (`TODO 3`)
Dans `assainirAnnuaireTerrain()`, interrogez `public."AnnuaireBrutTerrain"`, normalisez chaque numéro et insérez le résultat (`'VALIDE_E164'` ou `'INVALIDE'`) dans `public."AuditNumerosNettoyes"`.

---

## 📁 3. FICHIERS MIS À DISPOSITION
* `seed_tp_1_12.sql` : Script SQL créant `public."AnnuaireBrutTerrain"` (5 numéros tests) et `public."AuditNumerosNettoyes"`.
* `tp_1_12_starter.dart` : Programme Dart contenant les zones `TODO 1`, `TODO 2` et `TODO 3` à compléter et exécuter via `dart run tp_1_12_starter.dart`.

---

## ⚖️ 4. CRITÈRES DE RECETTE TECHNIQUE (17H15 PILE)
1. **Normalisation E.164 à 12 Chiffres (6 pts) :** Les 3 boutiques de Douala (`ORNY AUTO`, `TOKO PIECES`, `GARAGE AKWA NORD`) sont converties en `2376XXXXXXXX` ; `STAND FANTOME` et `FOURNISSEUR PARIS` sont marqués `'INVALIDE'`.
2. **Traçabilité Cloud (`AuditNumerosNettoyes`) (6 pts) :** Les **5 verdicts** sont enregistrés dans `public."AuditNumerosNettoyes"`.
3. **Rigueur et Défense Orale (8 pts) :** Explication au tableau de l'automate RegExp `^2376\d{8}$`, de la norme ITU-T E.164 et de l'encodage `Uri.encodeComponent` (RFC 3986).

---

## 📚 5. RESSOURCES AUTORISÉES (BILINGUES EN / FR)
* 🇬🇧 **Universités & Normes :** **MIT 6.045** (*Automata & Regular Expressions*), **ITU-T E.164** & **RFC 3986** (*URI Generic Syntax*).
* 🇬🇧 **Outils & Docs :** **Dart `RegExp` & `Uri` Docs** & **Regex101**.
* 🇫🇷 **Francophones :** **INRIA / École 42** (*Langages Réguliers*), **ART Cameroun** (*Plan National de Numérotation*) & **Documentation PostgreSQL FR** (`regexp_replace`).
* 🤖 **Copilote IA :** Autorisé pour la vérification syntaxique, mais toute incapacité à justifier le code entraînera l'invalidation du TP.
