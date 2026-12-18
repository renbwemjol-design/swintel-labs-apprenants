# 🏆 MINI-PROJET DE FIN DE SEMESTRE 2 — « L'OPTIMISEUR DE SOUTE ET TABLEAU DE BORD DÉCISIONNEL DU MARCHÉ »
## Département : Data, IA & Edge Systems — Projet Fil Rouge Swintel (Mois 6 — Semaines 9 à 12)
## Durée : 4 Semaines (140 Heures) | Modalité : En Binômes

---

## 🎯 1. CONTEXTE TERRAIN (MARCHÉ CAMP YABASSI, DOUALA)
Avec **100 000 alertes** accumulées et **35 boutiques** actives sur le marché automobile de Camp Yabassi, le réseau **Swintel** doit passer à l'échelle sans ralentir les smartphones Android ni saturer le serveur PostgreSQL. Votre binôme doit éliminer tous les `SELECT *` de l'application mobile, déployer des index partiels/couvrants et livrer **3 vues SQL décisionnelles (BI)** s'affichant en **moins de 30 ms** avec une réduction de **75 %** de la charge CPU serveur.

---

## 🛠️ 2. VOTRE MISSION D'INGÉNIERIE (SQL & FLUTTER)
### Étape 1 : Déploiement des 100 000 Alertes & 2 000 Bonus (`seed_mini_projet_palier_2.sql`)
1. Exécutez `seed_mini_projet_palier_2.sql` dans le **SQL Editor** de votre projet Supabase pour peupler `public."AlertesMP2_Test"` (100 000 lignes) et `public."BonusMP2_Test"` (2 000 lignes).
2. Ouvrez `mini_projet_palier_2_starter.sql` et repérez les 3 zones `TODO`.

### Étape 2 : Index Partiels/Couvrants & Vues BI (`TODO 1`, `TODO 2` & `TODO 3`)
* **`TODO 1` (Indexation Avancée) :** Déployer l'index partiel `idx_mp2_alertes_attente` (`WHERE statut_alerte = 'en_attente'`) et l'index couvrant `idx_mp2_bi_ca` sur `(resultat_deal) INCLUDE (type_flux, montant_exact)`.
* **`TODO 2` (3 Vues Décisionnelles BI) :** Créer `public.v_mp2_ca_flux` (CA cumulé par flux), `public.v_mp2_performance_courtiers` (classement `BonusCourtage`) et `public.v_mp2_delai_cloture` (temps moyen de clôture en secondes).
* **`TODO 3` (Preuve de Latence < 30 ms) :** Valider via `EXPLAIN (ANALYZE, BUFFERS)` un affichage sous **30 ms** (-75 % CPU).

---

## 📁 3. FICHIERS MIS À DISPOSITION
* `seed_mini_projet_palier_2.sql` : Script générant 100 000 alertes (`AlertesMP2_Test`) et 2 000 bonus (`BonusMP2_Test`).
* `mini_projet_palier_2_starter.sql` : Squelette SQL contenant les zones `TODO 1`, `TODO 2` et `TODO 3` à exécuter dans Supabase.

---

## ⚖️ 4. CRITÈRES DE RECETTE TECHNIQUE (SOUTENANCE SEMAINE 12 — 100 PTS)
1. **Élimination des `SELECT *` & Réduction Payload > 60 % (20 pts) :** Preuve chiffrée avant/après sur les écrans Flutter.
2. **Performance BI < 30 ms & -75 % CPU sous 100 000 Lignes (25 pts) :** `EXPLAIN (ANALYZE, BUFFERS)` démontrant l'usage des index partiels et couvrants (`Index Only Scan`).
3. **Raffinement Sémantique Edge NFD < 15 ms & Résilience Audio (35 pts) :** Normalisation Unicode NFD sans ReDoS et coupure instantanée des streams audio.
4. **Défense Orale Individuelle & Crash-Test en Direct (20 pts) :** Justification $\mathcal{O}(\log_B N)$ et résistance aux 5 pannes injectées par le jury CTO.

---

## 📚 5. RESSOURCES AUTORISÉES (BILINGUES EN / FR)
* 🇬🇧 **Universités & Livres :** **UC Berkeley CS186**, **CMU 15-415 / 15-445**, **Stanford CS193 & CS224N** & **Markus Winand** (*SQL Performance Explained*).
* 🇬🇧 **Docs :** **PostgreSQL Official Documentation** (*Partial & Covering Indexes, Views, `EXPLAIN ANALYZE`*).
* 🇫🇷 **Francophones :** **INRIA / CNAM** (*Optimisation de Requêtes, Vues Analytiques et Indexation*) & **Documentation PostgreSQL FR**.
* 🤖 **Copilote IA :** Autorisé pour la vérification syntaxique, mais toute incapacité à justifier le plan d'exécution entraînera l'invalidation de la soutenance.
