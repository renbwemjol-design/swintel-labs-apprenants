# 🔬 LAB INTENSIF : TP 1.7 — LE « BOUCLIER ANTI-DÉPASSEMENT D'ÉCRAN »
## Département : Data, IA & Edge Systems — Projet Fil Rouge Swintel
## Module associé : Module 1.10 — Optimisation du Rendu Graphique sous Contraintes Matérielles
## Durée : 4 heures cron (13h30 - 17h30) | Modalité : 100 % Individuel

---

## 🎯 1. CONTEXTE TERRAIN (MARCHÉ DE CAMP YABASSI, DOUALA)
Dans l'écran `lib/dashboard.dart`, les 3 cartes d'action (*Émettre Alerte G1*, *Activer le Radar G2*, *Ouvrir le Flux Direct*) sont empilées dans une `Column` rigide avec `Expanded`. Sur les terminaux compacts de la flotte (**Tecno Spark 9**, `320x480 dp`) réglés en police agrandie (`text_scale = 1.8`) ou en mode paysage sur support véhicule, la hauteur requise dépasse l'espace disponible (`RenderFlex Overflow`), bloquant l'interface en plein courtage.

---

## 🛠️ 2. VOTRE MISSION D'INGÉNIERIE
Vous devez concevoir en Dart le moteur de négociation géométrique inspiré de `LayoutBuilder` + `SingleChildScrollView` + `ConstrainedBox` et valider son comportement sur l'ensemble des terminaux de la flotte Supabase.

### Étape 1 : Déploiement Cloud & Injection des Profils Matériels
1. Ouvrez votre projet Supabase et exécutez `seed_tp_1_7.sql` dans le **SQL Editor**.
2. Exportez vos variables `SUPABASE_URL` et `SUPABASE_ANON_KEY` dans le terminal, puis ouvrez `tp_1_7_starter.dart`.

### Étape 2 : Calcul de Contraintes & Décision de Rendu (`TODO 1` & `TODO 2`)
* **`TODO 1` (`calculerHauteurRequiseCarte`) :** Calculer la hauteur minimale nécessaire d'une carte selon `textScale` : `hauteurBase (90.0) + (textScale - 1.0) * 45.0` (bornée avec `textScale` plafonné à `1.6` via `TextScaler.clamp`).
* **`TODO 2` (`evaluerLayoutAdaptatif`) :** Simuler le comportement de `LayoutBuilder` :
  * Si `largeurDp > 600` (mode paysage) : disposition en grille `ROW_GRILLE` (3 cartes côte à côte, hauteur disponible = `hauteurDp - 32`).
  * Sinon si `3 * hauteurCarte + 32 > hauteurDp` : activer le défilement `SCROLL_ACTIF` (`SingleChildScrollView` + `ConstrainedBox(minHeight: 110)`).
  * Sinon : étirer harmonieusement sur l'écran `FIT_PLEIN_ECRAN` (`ConstrainedBox(minHeight: hauteurDp)`).

### Étape 3 : Audit Cloud Multi-Terminaux (`TODO 3`)
Dans `auditerFlotteSwintel()`, interrogez `public."ProfilsTerminauxFlotte"` via l'API REST Supabase, évaluez chaque terminal et insérez le rapport dans `public."AuditRenduEcran"` avec `overflow_detecte: false`.

---

## 📁 3. FICHIERS MIS À DISPOSITION
* `seed_tp_1_7.sql` : Script SQL créant `public."ProfilsTerminauxFlotte"` (3 terminaux cibles) et `public."AuditRenduEcran"`.
* `tp_1_7_starter.dart` : Programme Dart contenant les zones `TODO 1`, `TODO 2` et `TODO 3` à compléter et exécuter via `dart run tp_1_7_starter.dart`.

---

## ⚖️ 4. CRITÈRES DE RECETTE TECHNIQUE (17H15 PILE)
1. **Zéro Overflow sur la Flotte (6 pts) :** Exécution sans erreur de `dart run tp_1_7_starter.dart` produisant `FIT_PLEIN_ECRAN` (`H=117.0dp`) pour `TECNO_SPARK_9_YABASSI`, `FIT_PLEIN_ECRAN` pour `SAMSUNG_GALAXY_A17` et `ROW_GRILLE` pour `TECNO_PAYSAGE_COMPTOIR`.
2. **Traçabilité Cloud (`AuditRenduEcran`) (6 pts) :** Les **3 rapports** sont enregistrés dans `public."AuditRenduEcran"` avec `overflow_detecte = false`.
3. **Rigueur et Défense Orale (8 pts) :** Explication au tableau de la loi *Constraints go down, Sizes go up* et du conflit fatal entre `SingleChildScrollView` et `Expanded`.

---

## 📚 5. RESSOURCES AUTORISÉES (BILINGUES EN / FR)
* 🇬🇧 **Documentation Officielle :** **Flutter Engineering Series** (*Understanding Constraints, BoxConstraints and Layout Rules*) & **Flutter Docs** (`LayoutBuilder`, `SingleChildScrollView`, `ConstrainedBox`, `FittedBox`).
* 🇬🇧 **Cours de Référence :** **MIT 6.813** (*UI Design & Implementation — Constraint-Based Layout*) & **Stanford CS193P** (*Adaptive Mobile Layouts*).
* 🇫🇷 **Références Francophones :** **Documentation Flutter en Français** (*Comprendre les contraintes de mise en page et corriger les erreurs RenderFlex Overflow*) & **CESI France / École 42** (*Ergonomie Mobile & Rendu Adaptatif*).
* 🤖 **Copilote IA :** Autorisé pour la vérification syntaxique, mais toute incapacité à justifier le code entraînera l'invalidation du TP.
