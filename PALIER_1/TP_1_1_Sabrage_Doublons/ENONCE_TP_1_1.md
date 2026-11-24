# 🔬 LAB INTENSIF : TP 1.1 — LE « SABRAGE DES DOUBLONS » & INTÉGRITÉ RÉFÉRENTIELLE
## Département : Data, IA & Edge Systems — Projet Fil Rouge Swintel
## Module associé : Module 1.1 — Épistémologie de la Donnée, Audit & Normalisation (SQL & PostgreSQL)
## Durée : 4 heures cron (13h30 - 17h30) | Modalité : 100 % Individuel

---

## 🎯 1. CONTEXTE TERRAIN (CAMP YABASSI, DOUALA)
La table de production `public."Magasins"` recense les boutiques partenaires du réseau **Swintel Automotive Network** à Douala. Lors des campagnes d'enrôlement sur le terrain, l'absence de garde-fous SQL stricts sur la colonne `telephone` a permis l'enregistrement multiple des mêmes boutiques sous des formats hétérogènes (`+237 699 11 22 33`, `699112233`, `237 699-11-22-33`).

Ces doublons faussent la cartographie GPS des vendeurs, dispersent l'historique de notation et polluent les statistiques du réseau.

---

## 🛠️ 2. VOTRE MISSION D'INGÉNIERIE
Vous devez concevoir et déployer une solution purement côté base de données (PostgreSQL) pour nettoyer l'historique existant, normaliser les numéros de téléphone camerounais et immuniser définitivement la table contre toute future corruption.

### Étape 1 : Déploiement et Injection du Jeu de Données
1. Ouvrez votre projet de test sur **Supabase** et accédez au **SQL Editor**.
2. Exécutez le script `seed_tp_1_1.sql` pour créer la structure de production `public."Magasins"` et charger les 8 enregistrements bruts issus du terrain.
3. Ouvrez le fichier `tp_1_1_starter.sql` pour compléter les trois chantiers suivants.

### Étape 2 : Audit & Partitionnement par Fenêtrage (`TODO 1`)
Écrivez une *Common Table Expression* (`WITH`) utilisant la fonction de fenêtrage `ROW_NUMBER() OVER (PARTITION BY ... ORDER BY created_at ASC, id ASC)` pour identifier les boutiques en double.
* **Règle métier :** Deux lignes désignent le même magasin si les **9 derniers chiffres significatifs** de leur numéro de téléphone (`RIGHT(REGEXP_REPLACE(telephone, '[^0-9]', '', 'g'), 9)`) sont identiques.

### Étape 3 : Purge Transactionnelle Atomique & Normalisation (`TODO 2`)
Encadrez votre opération dans une transaction SQL stricte (`BEGIN; ... COMMIT;`).
* Supprimez uniquement les doublons dont le rang est strictement supérieur à 1 (`rang > 1`), afin de conserver intacte la fiche historique la plus ancienne de chaque boutique.
* Normalisez tous les numéros survivants sur un format standard strict à **9 chiffres** (sans indicatif ni espaces).

### Étape 4 : Double Verrouillage Préventif en Production (`TODO 3`)
Un nettoyage ponctuel ne suffit pas : vous devez graver des règles d'intégrité permanentes dans le catalogue PostgreSQL de la table `public."Magasins"`.
* Posez une contrainte **`UNIQUE`** sur la colonne `telephone`.
* Posez une contrainte **`CHECK`** imposant le format camerounais à 9 chiffres stricts (`telephone ~ '^[0-9]{9}$'`).

---

## 📁 3. FICHIERS MIS À DISPOSITION
* `seed_tp_1_1.sql` : Script DDL de la table `public."Magasins"` et jeu de données bruité (8 lignes initiales, dont 4 doublons).
* `tp_1_1_starter.sql` : Squelette de code transactionnel contenant les zones `TODO` à compléter.

---

## ⚖️ 4. CRITÈRES DE RECETTE TECHNIQUE (17H15 PILE)
Lors du passage du Coach Technique sur votre poste, votre travail sera évalué selon le barème officiel (`SWINTEL_EVALUATION.md`) :
1. **Intégrité des données (6 pts) :** Après exécution de votre script (`TODO 1 & 2`), la table `public."Magasins"` doit contenir exactement **4 magasins uniques et normalisés** sur les 8 initiaux.
2. **Efficacité du double bouclier (6 pts) :** Le Coach tentera d'insérer un doublon propre (`'699112233'`) puis un numéro mal formaté (`'+237 699 11 22 33'`). PostgreSQL doit rejeter les deux tentatives (codes d'erreur `23505` et `23514`).
3. **Rigueur et Défense orale (8 pts) :** Capacité à expliquer au tableau le fonctionnement du partitionnement `PARTITION BY`, le rôle des expressions régulières et l'importance de l'atomicité transactionnelle (`BEGIN / COMMIT / ROLLBACK`).

---

## 📚 5. RESSOURCES AUTORISÉES (BILINGUES EN / FR)
* 🇬🇧 **Documentation Officielle PostgreSQL :** Sections *Window Functions (`ROW_NUMBER`)*, *`WITH` Queries (CTEs)*, *POSIX Regular Expressions (`REGEXP_REPLACE`, `~`)* et *DDL Constraints (`UNIQUE`, `CHECK`)*.
* 🇬🇧 **Cours de Référence :** **CMU 15-445** (*Database Systems — Relational Model & Advanced SQL*) & **UC Berkeley Data 8** (*Data Cleaning*).
* 🇫🇷 **Documentation PostgreSQL en Français :** *Traduction officielle PostgreSQL FR — Les fonctions de fenêtrage, les requêtes `WITH` et les contraintes d'intégrité*.
* 🇫🇷 **Référence Pratique SQL :** **SQL.sh** (*Cours sur la suppression des doublons, les expressions régulières et les transactions `BEGIN / COMMIT`*).
* 🤖 **Copilote IA :** Autorisé pour la vérification syntaxique, mais toute incapacité à justifier le code généré entraînera l'invalidation du TP.
