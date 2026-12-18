# 🔬 LAB INTENSIF : TP BONUS 2.7 — BLINDAGE RLS & BOUCLIER ANTI-IDOR
## Département : Data, IA & Edge Systems — Projet Fil Rouge Swintel
## Module associé : Passerelle Semestre 2 -> Semestre 3 (Sécurité RLS Module 1.2 Anti-IDOR) — Sécurité Row-Level Security (RLS) & Isolation Multi-Locataires
## Durée : 4 heures cron (13h30 - 17h30) | Modalité : 100 % Individuel

---

## 🎯 1. CONTEXTE TERRAIN (CAMP YABASSI, DOUALA)
Dans l'architecture mobile de **Swintel Automotive Network**, l'application Flutter communique directement avec PostgreSQL via l'API Supabase. Actuellement, la sécurité **Row-Level Security (RLS)** est désactivée sur les tables `"Alertes"` et `"BonusCourtage"`.

Un attaquant ayant extrait la clé publique `anon` de l'APK peut forger une requête HTTP pour espionner les points de courtage (`"BonusCourtage"`) d'un concurrent ou clôturer frauduleusement les alertes (`"Alertes"`) d'un autre vendeur (faille critique **IDOR**).

---

## 🛠️ 2. VOTRE MISSION D'INGÉNIERIE
Déployez un pare-feu cryptographique au niveau de chaque ligne PostgreSQL en vous appuyant sur l'identité extraite du jeton JWT (`auth.uid()::text`).

### Étape 1 : Activation du Verrou Global (`TODO 1`)
* Activez `ENABLE ROW LEVEL SECURITY` sur `public."Alertes"` et `public."BonusCourtage"`.
* Accordez les droits de base `SELECT, INSERT, UPDATE` au rôle `authenticated` sur ces deux tables.

### Étape 2 : Isolation Multi-Locataires sur `"BonusCourtage"` (`TODO 2`)
* Créez une politique `FOR SELECT` garantissant qu'un courtier authentifié ne puisse lire **que ses propres lignes** (`courtier_id = auth.uid()::text`).
* Créez une politique `FOR INSERT` lui permettant d'enregistrer ses propres bonus sans usurper l'ID d'un pair.

### Étape 3 : Bouclier Anti-IDOR sur `"Alertes"` (`TODO 3`)
* `FOR SELECT` : Tout utilisateur authentifié peut voir les alertes actives (`statut_alerte = 'en_cours'`) ainsi que tout son propre historique (`demandeur_id = auth.uid()::text`).
* `FOR INSERT` & `FOR UPDATE` : Seul le propriétaire (`demandeur_id = auth.uid()::text`) peut créer ou clôturer ses alertes (`USING` + `WITH CHECK`).

---

## 📁 3. FICHIERS MIS À DISPOSITION
* `seed_tp_1_2.sql` : Script DDL des tables `public."Alertes"` et `public."BonusCourtage"` avec les données de deux acteurs simulés (`Vendeur A` et `Vendeur B`).
* `tp_1_2_starter.sql` : Squelette de code contenant les zones `TODO` et le banc de test de simulation d'identité (`set_config`).

---

## ⚖️ 4. CRITÈRES DE RECETTE TECHNIQUE (17H15 PILE)
Lors du passage du Coach Technique sur votre poste, votre travail sera évalué selon le barème officiel (`SWINTEL_EVALUATION.md`) :
1. **Isolation des bonus (6 pts) :** Connecté sous l'identité de `Vendeur B`, une requête `SELECT * FROM "BonusCourtage"` ne doit renvoyer **que ses propres lignes** (0 ligne de `Vendeur A`).
2. **Bouclier Anti-IDOR (6 pts) :** Connecté sous `Vendeur B`, toute tentative d'insertion ou de modification (`UPDATE`) sur une alerte appartenant à `Vendeur A` doit être rejetée par PostgreSQL (erreur `42501` ou `0 ligne modifiée`).
3. **Rigueur et Défense orale (8 pts) :** Capacité à expliquer la différence entre `USING` et `WITH CHECK`, le rôle de `auth.uid()` et pourquoi la sécurité ne doit jamais reposer uniquement sur l'application Flutter.

---

## 📚 5. RESSOURCES AUTORISÉES (BILINGUES EN / FR)
* 🇬🇧 **Documentation Officielle PostgreSQL & Supabase :** *Row Security Policies (`CREATE POLICY`, `USING`, `WITH CHECK`)* & *Supabase Auth Helpers (`auth.uid()`)*.
* 🇬🇧 **Cybersécurité Applicative :** **OWASP API Security Top 10** (*API1:2023 — Broken Object Level Authorization / IDOR*).
* 🇫🇷 **Documentation PostgreSQL en Français :** *Traduction officielle PostgreSQL FR — Politiques de sécurité au niveau des lignes et gestion des rôles (`GRANT`)*.
* 🇫🇷 **Guides de Sécurité Francophones :** **ANSSI** (*Recommandations de sécurité JWT & API*) & **OWASP France** (*Guide des failles IDOR*).
* 🤖 **Copilote IA :** Autorisé pour la vérification syntaxique, mais toute incapacité à justifier le code généré entraînera l'invalidation du TP.
