# 🔬 LAB INTENSIF : TP 1.1 — LE SABRAGE DES DOUBLONS TEMPORELS
## Département : Data, IA & Edge Systems — Projet Fil Rouge Swintel
## Module associé : Module 1.1 — Modélisation et Persistance Relationnelle (SQL & PostgreSQL)
## Durée : 4 heures cron (13h30 - 17h30) | Modalité : 100 % Individuel

---

## 🎯 1. CONTEXTE TERRAIN (CAMP YABASSI, DOUALA)
Sur le terrain, les gérants et vendeurs de pièces détachées opèrent dans l'urgence du comptoir. Lorsqu'un client demande une pièce rare, il arrive fréquemment que le vendeur clique plusieurs fois de suite sur le bouton d'émission d'alerte sous l'effet du stress ou d'une latence réseau. 

Ces rafales polluent la table de production `public."Alertes"`, déclenchent des notifications redondantes sur toute la flotte et faussent les statistiques financières de courtage.

---

## 🛠️ 2. VOTRE MISSION D'INGÉNIERIE
Vous devez concevoir et déployer une solution purement côté base de données (PostgreSQL) pour nettoyer l'historique existant et immuniser le système contre les futurs doublons.

### Étape 1 : Déploiement et Injection du Jeu de Données
1. Ouvrez votre projet de test sur **Supabase** et accédez au **SQL Editor**.
2. Exécutez la structure de création de table fournie dans `tp_1_1_starter.sql`.
3. Injectez le jeu de données bruité issu du terrain contenu dans le fichier `seed_tp_1_1.sql` (8 lignes initiales).

### Étape 2 : Audit par Fonctions de Fenêtrage (`TODO 1`)
Écrivez une requête d'analyse utilisant une *Common Table Expression* (`WITH`) et la fonction de fenêtrage `LAG() OVER(...)` pour identifier toutes les alertes redondantes.
* **Règle métier :** Une alerte est considérée comme un doublon si elle a été émise par le **même demandeur** (`demandeur_id`), pour la **même marque** (`marque_concernee`) et la **même pièce** (`piece_concernee`), avec un intervalle de temps strictement inférieur à **2 minutes** (`< interval '2 minutes'`) par rapport à l'alerte précédente.

### Étape 3 : Purge Transactionnelle Atomique (`TODO 2`)
Encadrez votre opération de nettoyage dans une transaction SQL stricte (`BEGIN; ... COMMIT;`).
* Supprimez uniquement les lignes identifiées comme doublons à l'étape précédente.
* **Contrainte absolue :** La première alerte de chaque rafale doit être conservée intacte.

### Étape 4 : Bouclier Préventif en Production (`TODO 3`)
Un nettoyage ponctuel ne suffit pas. Vous devez empêcher le problème de se reproduire.
* Écrivez une fonction stockée en **PL/pgSQL** (`verifier_doublon_alerte()`) et attachez-la à un déclencheur (`BEFORE INSERT TRIGGER`) sur la table `public."Alertes"`.
* Si une nouvelle insertion viole la fenêtre de sécurité de 2 minutes pour un même triplet `(demandeur_id, marque_concernee, piece_concernee)`, le moteur PostgreSQL doit bloquer l'opération et lever une exception explicite (`RAISE EXCEPTION`).

---

## 📁 3. FICHIERS MIS À DISPOSITION
* `tp_1_1_starter.sql` : Squelette de code contenant la structure DDL de la table et les zones `TODO` à compléter.
* `seed_tp_1_1.sql` : Jeu de données simulé reproduisant les cas limites du marché de Camp Yabassi.

---

## ⚖️ 4. CRITÈRES DE RECETTE TECHNIQUE (17H15 PILE)
Lors du passage du Coach Technique sur votre poste, votre travail sera évalué selon le barème officiel (`EVALUATION.md`) :
1. **Intégrité des données (6 pts) :** Après exécution de votre purge (`TODO 2`), la table `public."Alertes"` doit contenir exactement **5 lignes survivantes** sur les 8 initiales.
2. **Efficacité du bouclier (6 pts) :** Le Coach tentera d'insérer manuellement un doublon à `11:17:30+01` pour le demandeur `237677445566` (Cardan Mercedes). Votre trigger doit rejeter l'insertion immédiatement.
3. **Rigueur et Défense orale (8 pts) :** Capacité à expliquer au tableau le fonctionnement du partitionnement `PARTITION BY` de votre fonction de fenêtrage et l'importance de l'atomicité transactionnelle.

---

## 📚 5. RESSOURCES AUTORISÉES
* **Documentation officielle PostgreSQL 16 :** Sections *Window Functions (`LAG`)*, *WITH Queries (CTEs)*, *PL/pgSQL* et *Triggers*.
* **Cours de référence :** CMU 15-445 (*Advanced SQL*) & Stanford CS145.
* **Copilote IA :** Autorisé pour la vérification syntaxique, mais toute incapacité à justifier le code généré entraînera l'invalidation du TP.
