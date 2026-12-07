# 🔬 LAB INTENSIF : TP 1.9 — PIPELINE TEMPS RÉEL (WAL) & AUTOMATE PL/PGSQL
## Département : Data, IA & Edge Systems — Projet Fil Rouge Swintel
## Module associé : Module 1.4 — Temps Réel, WebSockets & Pipelines de Streaming
## Durée : 4 heures cron (13h30 - 17h30) | Modalité : 100 % Individuel

---

## 🎯 1. CONTEXTE TERRAIN (ÉCRAN « MISSION FLASH » -> « COURTAGE MATCH »)
Lorsque le gérant **G1** propulse une alerte vocale pour un *« Amortisseur de Range Rover 2010 »*, les téléphones des spécialistes sélectionnés vibrent et déclenchent la sirène `.ogg`. Dès que l'un d'eux appuie sur le bouton **« J'ai la pièce »**, son offre est enregistrée dans `public."ReponsesAlertes"`.

Actuellement, le statut de l'alerte reste bloqué sur `'en_cours'` si le client mobile perd sa connexion 4G à Camp Yabassi, et aucun journal d'audit temps réel n'est alimenté côté serveur.

---

## 🛠️ 2. VOTRE MISSION D'INGÉNIERIE
Construisez un pipeline événementiel 100 % côté PostgreSQL reliant `public."Alertes"`, `public."ReponsesAlertes"` et un nouveau journal d'audit `public."JournalFlux"`.

### Étape 1 : Déploiement & Activation du Streaming WAL (`TODO 1`)
* Exécutez `seed_tp_1_9.sql` pour créer les tables `public."Alertes"`, `public."ReponsesAlertes"` et `public."JournalFlux"`, ainsi que 2 alertes actives émises par **G1**.
* Activez `REPLICA IDENTITY FULL` sur `public."Alertes"` et `public."ReponsesAlertes"`, et ajoutez-les à la publication temps réel `supabase_realtime` (si elle existe) ou créez une publication `swintel_cdc_pub`.

### Étape 2 : Automate PL/pgSQL « J'ai la pièce » (`TODO 2`)
* Écrivez une fonction déclencheur `public.on_reponse_specialiste()` (`RETURNS trigger LANGUAGE plpgsql`).
* Dès qu'un spécialiste insère une ligne dans `public."ReponsesAlertes"`, votre fonction doit :
  1. Passer `statut_alerte` de `'en_cours'` à `'repondue'` dans `public."Alertes"` pour l'alerte concernée (`NEW.id_alerte`).
  2. Insérer automatiquement une trace d'audit dans `public."JournalFlux"` (`type_evenement = 'OFFRE_RECUE'`, `alerte_id = NEW.id_alerte`, `details = NEW.nom_magasin`).

### Étape 3 : Attachement du Déclencheur (`TODO 3`)
* Attachez le déclencheur `trg_on_reponse_specialiste` (`AFTER INSERT ON public."ReponsesAlertes" FOR EACH ROW`).

---

## 📁 3. FICHIERS MIS À DISPOSITION
* `seed_tp_1_9.sql` : Structures DDL des tables `public."Alertes"`, `public."ReponsesAlertes"`, `public."JournalFlux"` et 2 alertes de test émises par **G1**.
* `tp_1_9_starter.sql` : Squelette de code contenant les zones `TODO 1 / 2 / 3` à compléter.

---

## ⚖️ 4. CRITÈRES DE RECETTE TECHNIQUE (17H15 PILE)
Lors du passage du Coach Technique sur votre poste, votre travail sera évalué selon le barème officiel (`SWINTEL_EVALUATION.md`) :
1. **Configuration CDC / WAL (6 pts) :** `pg_publication_tables` confirme que `public."Alertes"` et `public."ReponsesAlertes"` publient leurs changements temps réel.
2. **Automate PL/pgSQL (6 pts) :** Après simulation d'un clic sur *« J'ai la pièce »* (`INSERT` dans `"ReponsesAlertes"`), le statut de l'alerte bascule immédiatement à `'repondue'` et une ligne `'OFFRE_RECUE'` apparaît dans `"JournalFlux"`.
3. **Rigueur et Défense orale (8 pts) :** Capacité à expliquer le mécanisme du *Write-Ahead Log (WAL)*, le rôle de la variable `NEW` et l'avantage des WebSockets sur le polling.

---

## 📚 5. RESSOURCES AUTORISÉES (BILINGUES EN / FR)
* 🇬🇧 **Temps Réel & Déclencheurs :** **PostgreSQL Official Docs** (*Logical Replication, `ALTER PUBLICATION`, `CREATE TRIGGER` & PL/pgSQL*) & **Supabase Docs** (*Realtime Postgres Changes*).
* 🇬🇧 **Architecture Événementielle :** **Martin Kleppmann** (*Designing Data-Intensive Applications — Stream Processing & CDC*).
* 🇫🇷 **Documentation PostgreSQL en Français :** *Traduction officielle PostgreSQL FR — Les déclencheurs (`TRIGGER`), langage PL/pgSQL et réplication logique*.
* 🇫🇷 **Référence Pratique SQL :** **SQL.sh** (*Déclencheurs `CREATE TRIGGER` et procédures stockées*).
* 🤖 **Copilote IA :** Autorisé pour la vérification syntaxique, mais toute incapacité à justifier le code généré entraînera l'invalidation du TP.
