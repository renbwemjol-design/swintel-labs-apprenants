# 🧭 SEMAINE 0 : SAS D'IMMERSION, OUTILLAGE & ADHÉSION PBL
## Projet Fil Rouge : Écosystème Swintel Automotive Network (Douala, Zone CEMAC)
## Direction Scientifique & CTO : Major RJ (Enseignant-Chercheur en Mathématiques Appliquées)

---

## 🎯 SECTION I : OBJECTIFS DE LA SEMAINE DE SAS (35 HEURES)

1. **Mise à niveau technique (Outillage) :** Familiariser les profils issus des sciences dures (Mathématiques, Physique, Informatique) avec l'environnement de production moderne : terminal **Linux**, versioning **Git**, IDE Cloud **Google IDX**, Backend **Supabase** et langage **Dart / Flutter**.
2. **Adhésion à la pédagogie active (PBL) :** Évaluer l'autonomie, la curiosité et la résilience des apprenants face à des problèmes techniques concrets. Cette semaine permet à chacun de valider son adhésion à la méthode avant d'engager le Palier 1.

---

## 📅 SECTION II : DÉROULEMENT DÉTAILLÉ JOUR PAR JOUR

### 📅 JOUR 1 (Lundi) : Culture PBL, Architecture Cloud & Prise en Main de Google IDX
* **Matin (09h00 - 12h00) — Briefing d'Ouverture & Vision Cloud :**
  * Présentation des règles du jeu : philosophie *Carnegie Mellon / Holberton*, rôle du Coach Technique, et découverte fonctionnelle du Projet Fil Rouge **Swintel Automotive Network**.
  * *Notions théoriques :* Anatomie d'une architecture distribuée moderne (Client Mobile $\leftrightarrow$ API REST/WebSockets $\leftrightarrow$ Cloud BaaS $\leftrightarrow$ Edge Functions). Pourquoi le développement déporté dans le Cloud (Cloud IDE) élimine les barrières matérielles.
* **Après-midi (13h30 - 17h30) — Lab Pratique : Déploiement de l'Espace Google IDX :**
  * Ouverture des comptes Google IDX sur les ordinateurs personnels (BYOD).
  * Création d'un premier espace de travail Flutter vierge, exploration de l'interface (Explorateur de fichiers, Terminal intégré, aperçu Web).
  * **Défi du jour :** Compiler et lancer l'application compteur par défaut de Flutter et l'afficher sur son propre smartphone Android via câble USB (activation du mode Développeur et du débogage USB).
* **Ressources du Jour 1 :**
  * *Documentation officielle :* Google IDX Documentation (*Get started with Project IDX & Customizing workspaces with Nix*).
  * *Guide Android :* Android Developers (*Configure on-device developer options & USB debugging*).

---

### 📅 JOUR 2 (Mardi) : Survie en Milieu Linux (CLI) & Versioning Industriel avec Git
* **Matin (09h00 - 12h00) — La Ligne de Commande & le Travail Collaboratif :**
  * *Notions Linux :* Navigation dans l'arborescence (`cd`, `ls`, `pwd`), manipulation de fichiers (`mkdir`, `touch`, `cp`, `rm`, `cat`), gestion des droits (`chmod`), variables d'environnement et compression d'archives (`tar -czvf`).
  * *Notions Git & GitHub :* Fonctionnement d'un graphe orienté acyclique (DAG) de commits. Les commandes vitales : `git init`, `git status`, `git add`, `git commit`, `git push`, `git pull`, et gestion des branches (`git checkout -b`, `git merge`).
* **Après-midi (13h30 - 17h30) — Lab Pratique : Simulation de Crise Git :**
  * Configuration des clés SSH / tokens et création des dépôts GitHub individuels.
  * **Défi du jour :** Le Coach provoque volontairement un **conflit de fusion (*Merge Conflict*)** entre deux branches sur un même fichier Dart. L'apprenant doit résoudre le conflit proprement depuis le terminal Linux d'IDX et pousser un historique propre sur GitHub.
* **Ressources du Jour 2 :**
  * *Cours Universitaire d'Élite :* **MIT — The Missing Semester of Your CS Education** (Lectures 1, 2 & 6 : *Course Overview + The Shell*, *Shell Tools and Scripting*, *Version Control (Git)* — disponible gratuitement en vidéo et polycopié sur `missing.csail.mit.edu`).
  * *Livre de Référence :* **Pro Git** par Scott Chacon & Ben Straub (Chapitres 1 à 3 — en libre accès sur `://git-scm.com`).

---

### 📅 JOUR 3 (Mercredi) : Fondamentaux de l'Architecture Cloud BaaS (Supabase)
* **Matin (09h00 - 12h00) — Découverte de Supabase & des APIs REST :**
  * *Notions Cloud :* Comprendre comment une base de données relationnelle PostgreSQL est exposée automatiquement sous forme d'API REST grâce à `PostgREST`.
  * Différence critique entre clés publiques (`anonKey`) et clés d'administration (`service_role`). Découverte du stockage d'objets non structurés (Buckets).
* **Après-midi (13h30 - 17h30) — Lab Pratique : Premier Banc d'Essai Cloud :**
  * Création d'un projet de test gratuit sur Supabase.
  * Création d'une table simple `test_connexion` (`id`, `nom_apprenant`, `created_at`) via le Table Editor, insertion d'une ligne manuelle.
  * **Défi du jour :** Interroger et insérer une nouvelle ligne dans cette table directement depuis le terminal Linux d'IDX à l'aide de la commande réseau `curl` (avec injection des en-têtes `apikey` et `Authorization: Bearer`).
* **Ressources du Jour 3 :**
  * *Documentation Technique :* **Supabase Official Docs** (*Quickstart, Database & Auto-generated REST API via PostgREST*).
  * *Standards Web :* **MDN Web Docs** (*HTTP request methods: GET, POST & HTTP response status codes 200, 201, 400, 401, 403*).
  * *Outil CLI :* Manuel de référence **Everything curl** par Daniel Stenberg (Chapitres *HTTP requests & Headers*).

---

### 📅 JOUR 4 (Jeudi) : Logique Dart & Anatomie d'une Application Flutter
* **Matin (09h00 - 12h00) — Typage Fort & Programmation Asynchrone :**
  * *Notions Dart :* Typage statique strict (`String`, `int`, `double`, `bool`, `List`, `Map<String, dynamic>`), gestion de la nullité (*Null Safety* : `?`, `!`, `??`).
  * *Asynchronisme :* Comprendre l'Event Loop, les objets `Future`, `async` et `await` (indispensable pour les appels réseau non bloquants vers le cloud).
  * *Anatomie Flutter :* Tout est Widget (`StatelessWidget` vs `StatefulWidget`), arbre des widgets et gestion d'état local avec `setState()`.
* **Après-midi (13h30 - 17h30) — Lab Pratique : Raccordement Mobile-to-Cloud :**
  * Ajout du package `supabase_flutter` dans le fichier `pubspec.yaml` et initialisation dans `main.dart`.
  * **Défi du jour :** Écrire un écran Flutter minimaliste composé d'un champ texte (`TextField`) et d'un bouton (`ElevatedButton`). Lorsqu'on clique sur le bouton, l'application envoie le texte de manière asynchrone dans la table `test_connexion` créée la veille sur Supabase.
* **Ressources du Jour 4 :**
  * *Cours Universitaire :* **Harvard University CS50M** (*Mobile App Development* — Concepts d'états et d'interfaces réactives).
  * *Tutoriels Officiels :* **Dart Language Tour** (`dart.dev/language`) & **Google Codelab** (*Asynchronous programming: futures, async, await*).
  * *Intégration Cloud :* **Supabase Flutter Quickstart** (*Build a Flutter app with Supabase*).

---

### 📅 JOUR 5 (Vendredi) : Le Test d'Adhésion PBL (Mini-Hackathon de 4 Heures Cron)
* **Matin (09h00 - 12h00) — Recherche Autonome & Préparation :**
  * Aucun cours magistral. Les apprenants exploitent librement les documentations officielles et préparent leur architecture de base pour l'épreuve de l'après-midi.
* **Après-midi (13h30 - 17h30) — L'Épreuve du Feu (Mini-Hackathon Individuel) :**
  * **Énoncé de crise :** *« Créer en 4 heures cron une mini-application mobile nommée **Swintel Ping**. L'application doit capturer le nom de l'apprenant et l'heure exacte de son terminal, les envoyer dans une table Supabase commune, et afficher en temps réel la liste de tous les camarades de la salle qui ont déjà validé leur Ping. Le code doit être poussé sur GitHub avant 17h30 pile. »*
* **Clôture (17h30 - 18h00) — Débriefing & Engagement :**
  * Chaque apprenant fait le bilan de son expérience. Ceux qui adhèrent pleinement à cette autonomie technique signent leur charte d'engagement pour attaquer le **Palier 1 (Module 1.1)** dès le lundi suivant.
* **Ressources du Jour 5 :**
  * *Documentation Temps Réel :* **Supabase Flutter Realtime Docs** (*Listening to Postgres Changes & `.stream()`*).
  * *Composants UI :* **Flutter Widget Catalog** (*ListView.builder & StreamBuilder*).

---

## 📚 SECTION III : BIBLIOTHÈQUE DE RÉFÉRENCE DE LA SEMAINE 0 (SOCLE COMMUN)

Pour accompagner l'autonomie des apprenants tout au long de cette semaine d'immersion, le Centre met à disposition les références suivantes :
* **Culture Ingénierie & Pédagogie Active :** *How to Solve It* (George Pólya — Méthodologie mathématique de résolution de problèmes appliquée au débogage).
* **Plateformes d'Entraînement Interactives :** **DartPad** (`dartpad.dev` pour tester la logique Dart pure sans compiler) et **Learn Git Branching** (`learngitbranching.js.org` pour visualiser les graphes de commits).
* **Chaînes Techniques Officelles :** *Flutter YouTube Channel* (Série *Widget of the Week* et *Decoding Flutter*) & *Supabase YouTube Channel*.
