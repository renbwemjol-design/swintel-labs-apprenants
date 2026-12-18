# 🏆 MINI-PROJET DE FIN DE SEMESTRE 1 — « LA TOUR DE CONTRÔLE DES PIÈCES AUTOMOBILES »
## Département : Data, IA & Edge Systems — Projet Fil Rouge Swintel (Mois 3 — Semaines 9 à 12)
## Durée : 4 Semaines (140 Heures) | Modalité : En Binômes

---

## 🎯 1. CONTEXTE TERRAIN (MARCHÉ CAMP YABASSI, DOUALA)
Au terme du Semestre 1 (Fondations Architecture, SQL & Flux Temps Réel), votre binôme doit assembler le noyau opérationnel complet de **Swintel Automotive Network**. Lorsqu'un gérant émetteur **G1** (*Ets Kamga Auto*, `4.0511, 9.7085`) lance une alerte pour un **Amortisseur Toyota**, le système doit identifier uniquement les spécialistes certifiés situés dans un rayon de **$\le 5$ km** (excluant Bonabéri à ~8 km), verrouiller l'alerte de manière atomique, créditer **+10 points** au courtier gagnant et générer le lien de contact WhatsApp.

---

## 🛠️ 2. VOTRE MISSION D'INGÉNIERIE (SQL & DART)
### Étape 1 : Déploiement du Noyau Relationnel (`seed_mini_projet_palier_1.sql`)
1. Exécutez `seed_mini_projet_palier_1.sql` dans le **SQL Editor** de votre projet Supabase pour déployer `Magasins`, `Alertes` et `BonusCourtage` ainsi que les 3 boutiques de test de Douala.
2. Ouvrez `mini_projet_palier_1_starter.dart` et repérez les zones `TODO 1` et `TODO 2`.

### Étape 2 : Formule de Haversine & Orchestration Bout-en-Bout (`TODO 1` & `TODO 2`)
* **`TODO 1` (`calculerDistanceKm`) :** Implémenter la formule sphérique de Haversine ($R = 6371.0\text{ km}$) entre deux points GPS `(lat1, lng1)` et `(lat2, lng2)`.
* **`TODO 2` (`executerPipelineTourDeControle`) :** Émettre l'alerte `COMPTOIR` (`Amortisseur` / `Toyota`), filtrer les magasins `certifie` situés à **$\le 5.0\text{ km}$**, verrouiller `statut_alerte = 'reponse_<Magasin>'`, insérer **+10 points** dans `BonusCourtage` et afficher le lien `https://wa.me/<telephone>`.

---

## 📁 3. FICHIERS MIS À DISPOSITION
* `seed_mini_projet_palier_1.sql` : Script DDL/DML des tables `Magasins`, `Alertes`, `BonusCourtage` et des 3 boutiques de test de Douala.
* `mini_projet_palier_1_starter.dart` : Squelette Dart contenant les zones `TODO 1` et `TODO 2` à compléter et exécuter via `dart run mini_projet_palier_1_starter.dart`.

---

## ⚖️ 4. CRITÈRES DE RECETTE TECHNIQUE (SOUTENANCE SEMAINE 12 — 100 PTS)
1. **Intégrité Relationnelle & Contraintes SQL (25 pts) :** Schéma déployé sans erreur, unicité téléphone `237...` et zéro orphelin.
2. **Précision du Radar GPS Haversine <= 5 km (25 pts) :** Seul `Orny Auto Yabassi (G2)` (`0.19 km`) est retenu (`Bonaberi` à `~8 km` exclu).
3. **Verrouillage Atomique, Bonus +10 pts & Deep Link WhatsApp (25 pts) :** L'alerte passe à `reponse_Orny Auto Yabassi (G2)`, `+10 pts` sont crédités dans `BonusCourtage` et le lien `https://wa.me` est généré.
4. **Défense Orale & Crash-Test en Direct (25 pts) :** Maîtrise de l'architecture Flutter/Supabase et résistance aux pannes injectées par le jury.

---

## 📚 5. RESSOURCES AUTORISÉES (BILINGUES EN / FR)
* 🇬🇧 **Universités & Livres :** **UC Berkeley CS186** (*Relational Database Systems*), **CMU 15-445** (*Database Systems*) & **Martin Kleppmann** (*Designing Data-Intensive Applications*).
* 🇬🇧 **Docs :** **PostgreSQL Official Documentation** (*DDL, Constraints & PostgREST API*) & **Dart `dart:io` / `dart:math` Documentation**.
* 🇫🇷 **Francophones :** **INRIA / CNAM** (*Modélisation Relationnelle et Géométrie Sphérique*) & **Documentation PostgreSQL FR**.
* �� **Copilote IA :** Autorisé pour la vérification syntaxique, mais toute incapacité à justifier l'architecture entraînera l'invalidation de la soutenance.
