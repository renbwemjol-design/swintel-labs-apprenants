# 🏆 CAHIER DES CHARGES : MINI-PROJET DE FIN DE PALIER 2
## Projet : « L'Optimiseur de Soute et Tableau de Bord Décisionnel du Marché »
## Calendrier : Mois 6 — Semaines 9 à 12 (Durée : 4 Semaines / 140 Heures en Binômes)
## Direction Scientifique & CTO : Major RJ (Enseignant-Chercheur en Mathématiques Appliquées)

---

## 🎯 1. CONTEXTE & MISSION INDUSTRIELLE (CAMP YABASSI, DOUALA)
Avec **100 000 alertes** accumulées et **35 boutiques** actives sur le marché automobile de Camp Yabassi, le réseau **Swintel** doit passer à l'échelle sans ralentir les smartphones Android ni saturer le serveur PostgreSQL. Votre binôme est missionné pour auditer l'application, déployer des index partiels/couvrants et livrer un **Tableau de Bord Décisionnel (BI)** affichant les indicateurs financiers et opérationnels en **moins de 30 ms** avec une réduction de **75 %** de la charge CPU.

---

## 🏗️ 2. ARCHITECTURE À LIVRER (LES 4 BRIQUES DU PALIER 2)

### Brique A — Raffinement Sémantique Edge (`Module 2.1`)
* Intégrer la normalisation Unicode **NFD** et le dictionnaire de synonymes du terrain dans `whisper-transcribe/index.ts` (< 15 ms, zéro ReDoS).

### Brique B — Vues SQL Décisionnelles BI (`Module 2.2`)
* Créer 3 vues analytiques : `v_bi_ca_flux` (CA cumulé `presentiel` vs `distanciel`), `v_bi_performance_courtiers` (score `BonusCourtage` et taux de réponse) et `v_bi_delai_cloture` (temps moyen entre `created_at` et la clôture du deal).

### Brique C — Résilience Multimédia & Purge RAM (`Module 2.3`)
* Garantir des fallbacks graphiques (`errorBuilder`, `cacheWidth: 150`) dans `main.dart` et la coupure instantanée des streams audio (`StreamSubscription.cancel()`, `stop()`, `dispose()`) dans `alerte_flash_vendeur.dart`.

### Brique D — Sabrage des `SELECT *` & Indexation Partielle (`Module 2.4`)
* Remplacer 100 % des `.select('*')` Flutter par des projections nommées et déployer les index B-Tree descendants et partiels (`WHERE statut_alerte = 'en_attente'`) pour exécuter le tableau de bord BI en **< 30 ms** (-75 % CPU).

---

## 📅 3. PLANNING & JALONS HEBDOMADAIRES (140H — SEMAINES 9 À 12)
* **Semaine 9 (Jalon 1 — Audit & Projections) :** Audit complet des requêtes Flutter (`hub_alertes.dart`, `ecran_admin.dart`, `dashboard.dart`), suppression de tous les `.select('*')` et mesure avant/après du poids JSON.
* **Semaine 10 (Jalon 2 — Indexation & Vues BI) :** Injection des **100 000 alertes** de charge, création des index partiels/couvrants et déploiement des 3 vues SQL décisionnelles (< 30 ms).
* **Semaine 11 (Jalon 3 — Résilience Audio & Edge NLP) :** Intégration de la normalisation NFD dans `whisper-transcribe` et validation du « Sniper d'Audio Orphelin » en mode 3G dégradée.
* **Semaine 12 (Jalon 4 — Soutenance & Crash-Test 100 000 Lignes) :** Démonstration devant le jury CTO + injection de 5 scénarios de charge/pannes + défense orale individuelle.

---

## ⚖️ 4. GRILLE OFFICIELLE DE RECETTE SUR 100 POINTS (JURY CTO)
1. **Élimination des `SELECT *` & Réduction Payload > 60 % (20 pts) :** Preuve chiffrée avant/après sur les 35 magasins et les alertes.
2. **Performance BI < 30 ms & -75 % CPU sous 100 000 Lignes (25 pts) :** `EXPLAIN (ANALYZE, BUFFERS)` démontrant l'usage des index partiels et couvrants sur les 3 vues SQL.
3. **Raffinement Sémantique Edge NFD < 15 ms (20 pts) :** Désaccentuation et mapping exact des variantes du goudron sans ReDoS.
4. **Résilience Multimédia & Zéro Fuite RAM (15 pts) :** Coupure audio instantanée et fallback image 404 validés.
5. **Défense Orale Individuelle & Maîtrise Mathématique (20 pts) :** Justification $\mathcal{O}(\log_B N)$, Unicode NFD et plans d'exécution (note $< 10/20$ éliminatoire).

---

## 📦 5. LIVRABLES OBLIGATOIRES SUR LE DÉPÔT GIT DU BINÔME
* `sql/01_index_partiels_couvrants.sql` & `sql/02_vues_bi_decisionnelles.sql`
* `edge/whisper_nfd_cleaner.ts`
* `lib/` (Code Flutter nettoyé sans `.select('*')` avec écran BI intégré)
* `RAPPORT_BENCHMARK_PALIER_2.md` (Captures `EXPLAIN ANALYZE` avant/après prouvant -75 % CPU et < 30 ms).
