# 🏛️ PROGRAMME TECHNIQUE : DÉPARTEMENT "DATA, IA & EDGE SYSTEMS"
## Projet Fil Rouge : Écosystème Swintel Automotive Network (Douala, Zone CEMAC)
## Direction Scientifique & CTO : Major RJ (Enseignant-Chercheur en Mathématiques Appliquées)

---

## 📐 SECTION I : CADRAGE MÉTHODOLOGIQUE & PHILOSOPHIE DE L'ÉLITE

### 1. Le Filtre des Sciences Dures à l'Entrée
Pour garantir un niveau de sortie d'élite internationale (**AI Engineer, Data Engineer, Context Engineer**), le recrutement est soumis à un barrage strict :
*   **Diplômes exigés :** Licence (Bac+3) ou Master (Bac+4) en Mathématiques Appliquées, Physique Fondamentale, Informatique Théorique ou Élève-Ingénieur.
*   **Concours d'entrée :** Épreuve technique individuelle portant sur l'Algèbre Linéaire (espaces vectoriels, matrices), les Probabilités Conditionnelles (Théorème de Bayes, processus stochastiques) et la Complexité Algorithmique (notation Grand $\mathcal{O}$).

### 2. Le Rythme du Flow Opérationnel (35h / Semaine)
*   **Ancrage Théorique (Matins - 3h) :** Déconstruction mathématique des concepts (ressources *Stanford*, *MIT OpenCourseWare* et *Carnegie Mellon University*).
*   **TP Commando (Après-midis - 4h Cron) :** Lab intensif 100 % individuel sous Google IDX. L'I.A. (Cursor, Copilot) est autorisée uniquement comme copilote d'architecture.
*   **Squad Sprint (Vendredi après-midi) :** Réunion en équipe de 4 à 5 apprenants. Fusion des briques individuelles validées dans le dépôt Git commun Swintel.
*   **Règle d'or du CTO :** Chaque apprenant code personnellement 100 % des TP. Les 10 codes d'origine servent de *Master Code* de certification exclusif pour le Coach Technique.

---

## 🏔️ SECTION II : SEMESTRE 1 / SEMESTRE 1 (Mois 1 à 4 — 16 Semaines — Tronc Commun 1/2) — Infrastructure & Collecte
*Focus : Acquisition de la donnée brute depuis le mobile, stockage étanche et gestion opérationnelle (12 semaines de modules/TP + 4 semaines de Mini-Projet S1 + Certification Métier).*

### 📦 MODULE 1.1 : ÉPISTÉMOLOGIE DE LA DONNÉE, AUDIT & NORMALISATION DU SCHÉMA SWINTEL (Semaine 1)
* **Notions Théoriques (Matinées) :**
  * *Séance Inaugurale (Culture Data) :* Qu'est-ce qu'une donnée ? Pyramide DIKW (*Data $\rightarrow$ Information $\rightarrow$ Knowledge $\rightarrow$ Wisdom*), typologie des données (structurées, semi-structurées, non structurées), paradigme *Data-Centric AI* (*"Garbage In, Garbage Out"*) et limites des fichiers plats face aux SGBDR.
  * *Fondements Mathématiques & Audit Swintel :* Théorie des ensembles, algèbre relationnelle ($\sigma, \pi, \bowtie$), audit des types PostgreSQL (`uuid`, `numeric` pour les montants FCFA, `timestamptz`), et normalisation rigoureuse (**1NF $\rightarrow$ 3NF**) appliquée aux 4 tables de production de Swintel (`"Magasins"`, `"Alertes"`, `"ReponsesAlertes"`, `"BonusCourtage"`).
* **TP 1.1 : Le « Sabrage des Doublons » & Reconstruction Intègre (Après-midis)**
  * *Problème réel :* En l'absence de contrainte d'unicité sur la table `"Magasins"`, des boutiques de Douala ont été enregistrées plusieurs fois avec des numéros de téléphone formatés différemment (`+237 699...` vs `699...`).
  * *Livrable attendu :* Écrire un script SQL transactionnel utilisant des expressions de tables communes (**CTE / `WITH`**) et des fonctions de fenêtrage (**`ROW_NUMBER() OVER (PARTITION BY ...)`**) pour nettoyer et purger les doublons tout en conservant la fiche historique la plus ancienne, puis verrouiller la table avec une contrainte `UNIQUE` et proposer vos évolutions architecturales du schéma Swintel.
* **Ressources Bilingues du Module 1.1 :**
  * 🇬🇧 *Culture Data :* **UC Berkeley Data 8** (*Foundations of Data Science*) & **Andrew Ng** (*Data-Centric AI Resource Hub*).
  * 🇬🇧 *Bases de Données :* **CMU 15-445 Database Systems** (Andy Pavlo — *Relational Model & Algebra*) & **PostgreSQL Official Docs** (*Window Functions & Constraints*).
  * 🇫🇷 *Culture Data & IA :* **Collège de France — Chaire Sciences des Données** & **INRIA** (*De la donnée brute à l'Intelligence Artificielle*).
  * 🇫🇷 *Bases de Données :* **Cours CNAM / INRIA** (*Modèle Relationnel, Algèbre Relationnelle et Normalisation 1NF-3NF* par Serge Abiteboul) & **Documentation PostgreSQL en Français**.


### 🛠️ Module 1.2 : Cloud de Données Opérationnel (BaaS - Supabase Base)
*   **Calendrier :** Semaine 1 (Jours 4-5)
*   **Programme :** Architecture sans serveur et routage API `PostgREST`. Sécurité périphérique par clés (`anonKey`) et en-têtes HTTP (`apikey`, `Authorization`). Gestion du stockage d'objets non structurés (Buckets) et génération d'URLs publiques CDN (`getPublicUrl`).
*   **Code Swintel Fil Rouge :** Initialisation et accès stockage dans `main.dart` et `creer_alerte.dart` :
    ```dart
    await Supabase.initialize(url: 'https://supabase.co', anonKey: 'eyJhbGciOiJIUzI1NiIs...');
    final audioUrl = _supabase.storage.from('audios_recrutement').getPublicUrl(fileName);
    ```
*   **Ressources :** *Supabase Engineering Foundations* ; *Cloud Object Storage Architecture* (Google Cloud) ; Documentation *PostgREST Core*.

### 🛠️ Module 1.3 : Architecture des Terminaux Mobiles de Collecte (Flutter Foundations)
*   **Calendrier :** Semaine 2 (Jours 1-3)
*   **Programme :** Cycle de vie des composants réactifs (`initState()`, `setState()`, `dispose()`). Échantillonnage et encodage audio matériel (`AudioEncoder.aacLc`, débits optimisés sous contrainte réseau).
*   **Code Swintel Fil Rouge :** Capture audio binaire dans `creer_alerte.dart` :
    ```dart
    await _audioRecorder.start(
      const RecordConfig(encoder: AudioEncoder.aacLc, bitRate: 32000, sampleRate: 16000),
      path: cheminSecurise,
    );
    ```
*   **TP 1.2 (4h cron) — La Soute de Secours :** Implémenter un cache local (SQLite ou Hive) pour stocker temporairement l'audio (`Uint8List`) et le GPS lors d'une coupure réseau à Douala, avec synchronisation automatique au retour du signal.
*   **Ressources :** Harvard *CS50M: Mobile App Development* ; *Flutter in Action* (Manning Publications).

### 🛠️ Module 1.4 : Persistance d'État Locale et Cycle de vie Mobile (SharedPreferences)
*   **Calendrier :** Semaine 2 (Jours 4-5)
*   **Programme :** I/O asynchrones sur la mémoire flash via des structures Clé-Valeur. Algorithmes de routage d'amorçage selon la présence d'un identifiant matériel.
*   **Code Swintel Fil Rouge :** Aiguillage au démarrage dans `main.dart` :
    ```dart
    final SharedPreferences prefs = snapshot.data!;
    final String? telephoneLocal = prefs.getString('telephone_local');
    if (telephoneLocal != null && telephoneLocal.isNotEmpty) {
      return SwintelRadarGate(...);
    } else { return const EcranEnregistrementScreen(); }
    ```
*   **TP 1.3 (4h cron) — La Sentinelle d'Amorçage :** Coder un intercepteur exigeant une validation OTP par SMS en cas d'absence de `telephone_local` avant d'ouvrir l'application.

### 🛠️ Module 1.5 : Capture des Capteurs Matériels et Permissions Critiques
*   **Calendrier :** Semaine 3 (Jours 1-2)
*   **Programme :** Gestion des permissions Android au runtime. Capture de coordonnées satellitaires haute précision (`Geolocator`) et manipulation de fichiers images natifs (`ImagePicker`).
*   **Code Swintel Fil Rouge :** Requête GPS dans `main.dart` :
    ```dart
    LocationPermission permission = await Geolocator.requestPermission();
    Position position = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
    ```
*   **TP 1.4 (4h cron) — Le Traceur de Goudron :** Ajouter un contrôle géométrique dans `_capturerPosition` pour lever une exception et bloquer le formulaire si les coordonnées sortent d'un rayon de 25 km autour de Camp Yabassi.

### 🛠️ Module 1.6 : Pipelines d'Ingestion Hybrides (Binaire & Relationnel)
*   **Calendrier :** Semaine 3 (Jours 3-5)
*   **Programme :** Séquençage asynchrone des transactions mixtes : téléverser le fichier brut non structuré, récupérer son URL CDN, puis injecter la métadonnée dans la table SQL. Compression pré-transfert (`imageQuality: 50`) pour le réseau mobile de Douala.
*   **Code Swintel Fil Rouge :** Pipeline photo et insertion dans `main.dart` :
    ```dart
    await Supabase.instance.client.storage.from('photos_magasins').uploadBinary(path, bytes);
    imageUrl = Supabase.instance.client.storage.from('photos_magasins').getPublicUrl(path);
    await Supabase.instance.client.from('Magasins').insert({'image_url': imageUrl, ...});
    ```
*   **TP 1.5 (4h cron) — Le Réducteur Énergétique de Fichiers :** Modifier `_prendrePhoto` pour forcer une re-compression asynchrone locale si le binaire dépasse 2 Mo avant l'appel à `uploadBinary`.
*   **Ressources :** *Designing Data-Intensive Applications* (Martin Kleppmann - O'Reilly) ; *Supabase Storage Pipelines Best Practices*.

### 🛠️ Module 1.7 : Principes de l'Axe de Sécurité par Dissimulation (Easter Eggs)
*   **Calendrier :** Semaine 4 (Jours 1-2)
*   **Programme :** Durcissement des accès par obscurcissement de l'IHM. Dissimulation de routes d'administration via des détecteurs gestuels discrets (`onLongPress`) sur des composants passifs.
*   **Code Swintel Fil Rouge :** Accès administrateur caché dans `main.dart` :
    ```dart
    title: GestureDetector(
      onLongPress: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const EcranAdminSecret()));
      },
      child: const Text('Réseau Pièces'),
    )
    ```
*   **TP 1.6 (4h cron) — La Porte Sacrée de l'Admin :** Intercepter le déclencheur `onLongPress` pour ouvrir un pavé numérique exigeant un code PIN secret à 4 chiffres ou une validation biométrique avant d'autoriser l'accès à `EcranAdminSecret`.
*   **Ressources :** *OWASP Mobile Application Security Verification Standard (MASVS)* ; *Android App Security & Hardening Techniques* (Coursera).

### 🛠️ Module 1.8 : Clôture Étanche des Connexions Asynchrones
*   **Calendrier :** Semaine 4 (Jours 3-5)
*   **Programme :** Gestion fine de l'allocation mémoire (RAM) des terminaux mobiles. Prévention des fuites de mémoire (*Memory Leaks*) induites par les tunnels WebSockets ouverts en tâche de fond. Annulation systématique des abonnements (`StreamSubscription.cancel()`).
*   **Code Swintel Fil Rouge :** Démontage étanche du canal d'écoute dans `swintel_radar.dart` :
    ```dart
    @override
    void dispose() {
      _radarSubscription?.cancel();
      super.dispose();
    }
    ```
*   **Ressources :** Google Flutter Performance Guide (*Using DevTools Memory profiler to track memory leaks*) ; *Dart Streams Lifecycle Management*.

### 🛠️ Module 1.9 : Internationalisation (i18n) des Flux de Données Textuels
*   **Calendrier :** Semaine 5 (Jours 1-2)
*   **Programme :** Architecture multilingue des applications de terrain. Interrogation des paramètres régionaux de l'OS (`Localizations.localeOf`) et implémentation d'arbres de chaînes conditionnelles (Anglais/Français) adaptées au courtage automobile d'Afrique Centrale.
*   **Code Swintel Fil Rouge :** Détection linguistique native dans `dashboard.dart` :
    ```dart
    final String codeLangue = Localizations.localeOf(context).languageCode;
    final bool isEnglish = codeLangue == 'en';
    Text(isEnglish ? 'CHOOSE YOUR ACTION' : 'CHOISISSEZ VOTRE ACTION')
    ```
*   **Ressources :** Guide officiel Flutter (*Internationalizing Flutter apps*) ; *Software Internationalization Essentials*.

### 🛠️ Module 1.10 : Optimisation du Rendu Graphique sous Contraintes Matérielles (Responsive UI)
*   **Calendrier :** Semaine 5 (Jours 3-5)
*   **Programme :** Allocation spatiale dynamique (`Expanded`, `BoxConstraints`) et prévention des débordements de trame visuelle (Anti-Overflow) pour garantir la compatibilité matérielle entre les terminaux de la flotte (Samsung A17 vs Tecno 9).
*   **Code Swintel Fil Rouge :** Verrouillage des dimensions dans `dashboard.dart` :
    ```dart
    Expanded(
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(shape: RoundedRectangleBorder(...)),
        child: Column(mainAxisSize: MainAxisSize.min, ...),
      ),
    )
    ```
*   **TP 1.7 (4h cron) — Le Bouclier Anti-Dépassement d'Écran :** Remplacer la structure fixe du tableau de bord de `dashboard.dart` par un `LayoutBuilder` couplé à un `SingleChildScrollView` pour absorber les tailles de police géantes sur Tecno 9 sans crash de rendu.
*   **Ressources :** Flutter Engineering Series (*Understanding constraints, BoxConstraints and layout rules*).

### 🛠️ Module 1.11 : Ingestion Cloud de Flux Binaires (Storage Backend API)
*   **Calendrier :** Semaine 6 (Jours 1-2)
*   **Programme :** Administration des points de terminaison de stockage cloud non structurés. Téléversement direct de flux binaires et sécurisation des métadonnées d'encapsulation HTTP via le forçage du paramètre `Content-Type` (`audio/m4a`).
*   **Code Swintel Fil Rouge :** Envoi forcé du conteneur audio dans `creer_alerte.dart` :
    ```dart
    await _supabase.storage.from('audios_recrutement').uploadBinary(
          fileName,
          _audioBytes!,
          fileOptions: const FileOptions(contentType: 'audio/m4a'),
        );
    ```
*   **TP 1.8 (4h cron) — Le Gardien de Soute (Validation MIME Cloud) :** Écrire une politique d'accès stricte sur le bucket `audios_recrutement` pour rejeter tout fichier dont le type MIME n'est pas `audio/m4a` ou dont la taille dépasse 5 Mo.
*   **Ressources :** *Architecting Storage Solutions* (AWS/Google Cloud) ; *Supabase Files Storage Security Deep-Dive*.

### 🛠️ Module 1.12 : Écriture et Ingestion Transactionnelle (Postgres Insert REST API)
*   **Calendrier :** Semaine 6 (Jours 3-5)
*   **Programme :** Traduction des appels API REST clients en requêtes transactionnelles SQL `INSERT`. Gestion des colonnes générées côté serveur (`uuid`, `now()`) et intégrité des écritures partielles.
*   **Code Swintel Fil Rouge :** Insertion transactionnelle depuis le mobile dans `creer_alerte.dart` :
    ```dart
    await _supabase.from('Alertes').insert({
      'demandeur_id': widget.idGerant,
      'type_flux': _typeFluxSelected,
      'audio_url': audioUrl,
      'statut_alerte': 'en_attente',
      'marque_concernee': marqueExtraite,
      'piece_concernee': pieceExtraite,
    });
    ```
*   **TP 1.9 (4h cron) — Le Tracing des Transactions du Goudron :** Créer une table d'audit `Logs_Propulsion` et écrire un déclencheur (Trigger PL/pgSQL) qui copie automatiquement l'identifiant et l'horodatage précis de chaque alerte insérée par l'APK.
*   **Ressources :** UC Berkeley *CS186: Introduction to Database SQL Queries* ; Manuel officiel *PostgreSQL 16: Triggers & PL/pgSQL*.

### 🛠️ Module 1.13 : Extraction Chirurgicale et Évitement de Latence au Réveil
*   **Calendrier :** Semaine 7 (Jours 1-2)
*   **Programme :** Optimisation des opérations d'I/O réseau entre le terminal mobile et le cloud. Élimination du surpoids de parsing JSON côté client par extraction unitaire plate via `.limit(1).maybeSingle()`.
*   **Code Swintel Fil Rouge :** Vérification anti-latence au démarrage dans `moteur_courtage.dart` :
    ```dart
    final alerteEnBase = await _supabase
        .from('Alertes')
        .select('statut_alerte')
        .order('created_at', ascending: false)
        .limit(1)
        .maybeSingle();
    ```
*   **TP 1.11 (4h cron) — Le Scanner du Premier Réveil :** Écrire un script de benchmark sous Google IDX comparant le téléchargement d'une liste brute face à l'extraction unitaire `.maybeSingle()`, prouvant une réduction de 60 % du trafic réseau.
*   **Ressources :** *High Performance Browser Networking* (Ilya Grigorik - O'Reilly) ; *PostgREST Performance Tuning*.

### 🛠️ Module 1.14 : Normalisation et Standardisation des Identifiants (Data Cleansing & RegEx)
*   **Calendrier :** Semaine 7 (Jours 3-5)
*   **Programme :** Application des Expressions Régulières (RegEx) pour décaper et normaliser les chaînes complexes saisies sur le terrain. Suppression des caractères parasites et injection dynamique de l'indicatif pays (`237` Cameroun).
*   **Code Swintel Fil Rouge :** Formatage téléphonique dans `moteur_courtage.dart` :
    ```dart
    String numeroPropre = telephone.replaceAll(RegExp(r'[\s\-\+\(\)]'), '');
    if (!numeroPropre.startsWith('237')) { numeroPropre = '237\$numeroPropre'; }
    final String urlWhatsApp = "whatsapp://send?phone=\$numeroPropre&text=...";
    ```
*   **TP 1.12 (4h cron) — Le Décapage Chirurgical de Numéros :** Concevoir un script Python/JS sous IDX capable de nettoyer un jeu de 1 000 numéros saisis de manière anarchique pour en extraire systématiquement une chaîne standardisée de 12 chiffres.
*   **Ressources :** MIT OpenCourseWare *Regular Expressions Fundamentals* ; Plateforme interactive *Regex101*.

### 🛠️ Module 1.15 : Pipelines d'Ingestion d'Onboarding Multimédia
*   **Calendrier :** Semaine 8 (Jours 1-5)
*   **Programme :** Orchestration complète de l'inscription de flotte : téléversement préalable de la photo de façade (`File`), récupération de l'URL publique, insertion relationnelle globale dans `Magasins` et verrouillage des `SharedPreferences` locales.
*   **Code Swintel Fil Rouge :** Pipeline d'onboarding dans `ecran_enregistrement.dart` :
    ```dart
    final File fichierPhysique = File(_imageFacade!.path);
    await _supabase.storage.from('photos_magasins').upload('public/\$nomFichier', fichierPhysique);
    urlPhotoFinale = _supabase.storage.from('photos_magasins').getPublicUrl('public/\$nomFichier');
    await _supabase.from('Magasins').insert({'image_url': urlPhotoFinale, 'telephone': tel, ...});
    ```
*   **TP 1.13 (4h cron) — L'Amortisseur de Temps de Réponse GPS :** Intégrer un verrou temporel (`timeLimit: const Duration(seconds: 3)`) sur le capteur GPS. En cas de signal faible en boutique, avorter la recherche et injecter les coordonnées de repli de Camp Yabassi (`4.0510, 9.7679`).
*   **Ressources :** *Mobile App Onboarding Data Architectures* (Google I/O) ; Documentation *Supabase Data Storage API*.

### 📁 Mini-Projet de Fin de Semestre 1 (Semaines 9 à 12 — Durée : 1 Mois)
*   **Nom du Projet :** L'Infrastructure d'Enrôlement Multimédia Éco-Efficiente.
*   **Mission (En Binômes) :** Déployer et sécuriser un environnement BaaS complet pour une flotte de 35 magasins avec cloisonnement étanche des compartiments de stockage d'images. Les binômes doivent automatiser la génération des chemins uniques, associer les URLs publiques aux tables relationnelles et valider la synchronisation hors-ligne.

### 🏁 Bilan d'Étape & Livrables Projet Fil Rouge (Fin du Mois 3)
*   **Livrables Techniques :** Tables PostgreSQL (`Alertes`, `Magasins`, `Logs_Propulsion`) déployées et indexées. L'écran `ecran_enregistrement.dart` capte et propulse les façades et positions GPS. L'APK gère le routage d'amorçage via la mémoire flash locale.
*   **Passeport de Compétences :** Modélisation Relationnelle Postgres, Architecture BaaS (Supabase), Pipeline d'Ingestion Hybride Multimédia, Développement Réactif Mobile (Flutter/Dart), Interconnexion Matérielle (Sensor Ingestion), Programmation Défensive sous Contrainte Réseau.
*   **Métiers Praticables :** Administrateur de Base de Données Junior (DBA), Data Collector Cloud, Intégrateur IoT de Collecte, Développeur Mobile Junior.

---

### 🛠️ Module 1.16 : Cloisonnement RLS Multi-Rôles & Tests Automatisés d'Ingestion (Semaines 9 à 12 — Mois 3)
* **Programme :** Théorie du contrôle d'accès par ligne (*Row Level Security — RLS* PostgreSQL `USING` / `WITH CHECK`), prévention des élévations de privilèges horizontales (IDOR entre courtiers/magasins), écriture de tests unitaires et d'intégration API automatisés (`flutter test` + requêtes REST de non-régression) et préparation de l'épreuve de positionnement S1.
* **TP 1.14 (4h cron) — Le Verrou RLS Multi-Tenant & Suite de Tests d'Intégration :** Activer `ROW LEVEL SECURITY` sur `"Alertes"` et `"BonusCourtage"` afin qu'un courtier ne puisse modifier que ses propres alertes (`demandeur_id = auth.uid()::text`), et prouver le blocage (`HTTP 403` / `0 rows`) via un script de test automatisé.

### 🎓 Certification Intermédiaire S1 & Passerelle d'Admission Parallèle (Fin du Mois 4 — Semaine 16)
* **Certificat Délivré :** **Certificat S1 — Développeur Mobile & Cloud Data Junior** (Passeport vérifiable GitHub).
* **Métiers Exercables Immédiatement :** Administrateur de Base de Données Junior (DBA), Développeur Mobile Flutter Junior, Intégrateur Cloud/BaaS, Data Collector & Intégrateur IoT Terrain.
* **Passerelle Externe vers le Semestre 2 :** Tout candidat externe souhaitant intégrer directement le **Semestre 2 (Mois 5)** doit réussir l'**Épreuve Pratique de Positionnement S1 (4h cron)** (modélisation `3NF`, RLS étanche et pipeline d'ingestion mobile/API) suivie d'un **Sas d'Intégration Swintel (2 jours)**.

---

### 🛠️ Module 1.16 : Cloisonnement RLS Multi-Rôles & Tests Automatisés d'Ingestion (Semaines 9 à 12 — Mois 3)
* **Programme :** Théorie du contrôle d'accès par ligne (*Row Level Security — RLS* PostgreSQL `USING` / `WITH CHECK`), prévention des élévations de privilèges horizontales (IDOR entre courtiers/magasins), écriture de tests unitaires et d'intégration API automatisés (`flutter test` + requêtes REST de non-régression) et préparation de l'épreuve de positionnement S1.
* **TP 1.14 (4h cron) — Le Verrou RLS Multi-Tenant & Suite de Tests d'Intégration :** Activer `ROW LEVEL SECURITY` sur `"Alertes"` et `"BonusCourtage"` afin qu'un courtier ne puisse modifier que ses propres alertes (`demandeur_id = auth.uid()::text`), et prouver le blocage (`HTTP 403` / `0 rows`) via un script de test automatisé.

### 🎓 Certification Intermédiaire S1 & Passerelle d'Admission Parallèle (Fin du Mois 4 — Semaine 16)
* **Certificat Délivré :** **Certificat S1 — Développeur Mobile & Cloud Data Junior** (Passeport vérifiable GitHub).
* **Métiers Exercables Immédiatement :** Administrateur de Base de Données Junior (DBA), Développeur Mobile Flutter Junior, Intégrateur Cloud/BaaS, Data Collector & Intégrateur IoT Terrain.
* **Passerelle Externe vers le Semestre 2 :** Tout candidat externe souhaitant intégrer directement le **Semestre 2 (Mois 5)** doit réussir l'**Épreuve Pratique de Positionnement S1 (4h cron)** (modélisation `3NF`, RLS étanche et pipeline d'ingestion mobile/API) suivie d'un **Sas d'Intégration Swintel (2 jours)**.
