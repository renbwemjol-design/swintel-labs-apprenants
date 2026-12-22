# 🏆 MINI-PROJET FINAL SEMESTRE 4 : LA MATRICE DE COURTAGE GIST-CDC
## Département : Data, IA & Edge Systems — Projet Fil Rouge Swintel (Mois 15, Semaines 13 à 16)
## Synthèse des Modules : Module 4.1 (PostGIS GIST/Voronoï) + Module 4.2 (CDC Realtime) + Module 4.3 (DevSecOps)
## Durée : 4 Semaines (20 Jours — Escouades de 3 Apprenants) | Jury de Certification CTO

---

## 🎯 1. CONTEXTE TERRAIN (ORCHESTRATION EDGE & TOPOLOGIE TEMPS RÉEL À DOUALA)
Votre escouade doit assembler en un pipeline unifié les trois briques critiques du Semestre 4 pour *Swintel — Réseau Pièces Afrique* :
1. **Routage Topologique Voronoï-GIST (`router_alerte_voronoi_gist`) :** Identifier instantanément la boutique dominante (cellule de Voronoï la plus proche) et l'ensemble des boutiques actives dans un rayon de `5 km` autour d'un acheteur à Camp Yabassi (`4.0520, 9.7090`).
2. **Sentinelle CDC Sélective (`>= 70 %` économie) :** Filtrer le flux des mutations `Alertes` pour ne propager au mobile que les événements `'en_attente'` et `'reponse_*'` / `'réponse_*'`.
3. **Certificat DevSecOps (`score_owasp_pct = 100 %`) :** Contrôler avant toute diffusion qu'aucun secret en clair ne subsiste dans le manifeste de déploiement et journaliser le bilan complet dans `public."AuditMatricePalier4"`.

---

## 🛠️ 2. VOTRE MISSION D'INGÉNIERIE (SYNTHÈSE BOUT EN BOUT)
Complétez `mp_4_starter.ts` (Deno / TypeScript) pour orchestrer la Matrice de Courtage GIST-CDC :
* **`TODO 1` (Routage Spatial RPC) :** Appeler `/rest/v1/rpc/router_alerte_voronoi_gist` avec `{ lat_c: 4.0520, lng_c: 9.7090 }`, extraire le `magasin_leader` (distance minimale) et le nombre total de `magasins_rayon_5km` (`4` attendus, Bonabéri exclu).
* **`TODO 2` (Filtrage CDC Sélectif) :** Charger `/rest/v1/Alertes`, filtrer `'en_attente'`, `'reponse_*'` et `'réponse_*'` et prouver une réduction de trafic **$\ge 70\%$**.
* **`TODO 3` (Certification OWASP & Télémétrie Finale) :** Vérifier `score_owasp_pct = 100` (`0` fuite) et enregistrer la preuve dans `public."AuditMatricePalier4"`.

---

## 📁 3. FICHIERS MIS À DISPOSITION
* `seed_mp_4.sql` : Script SQL créant `public."Magasins"` (index `GIST`), `public."Alertes"` (10 mutations mixtes), `public."AuditMatricePalier4"` et la fonction RPC `router_alerte_voronoi_gist`.
* `mp_4_starter.ts` : Squelette Deno/TypeScript autonome contenant les zones `TODO 1`, `TODO 2` et `TODO 3` à exécuter avec `deno run --allow-net --allow-env`.

---

## ⚖️ 4. CRITÈRES DE CERTIFICATION DEVANT LE JURY CTO (20 POINTS)
1. **Topologie Voronoï-GIST & Latence `< 5 ms` (6 pts) :** Identification exacte de `Ets Kamga Pièces` comme boutique dominante (`magasin_leader`) et de **4 magasins** dans le rayon de `5 km` (exclusion de `Dépôt Bonabéri Rail`).
2. **Bus CDC Réactif & Économie $\ge 70\%$ (6 pts) :** Transmission exclusive des **3 mutations éligibles** (`70.0 %` de réduction de trafic).
3. **Durcissement DevSecOps & Audit Cloud (4 pts) :** Score OWASP **`100 %`** (`0` secret exposé) et insertion confirmée dans `public."AuditMatricePalier4"`.
4. **Défense Orale Individuelle au Tableau (4 pts) :** Maîtrise démontrée des 3 piliers (WGS 84/GIST, WAL/`pgoutput`, obfuscation AST/CI-CD).

---

## 📚 5. RESSOURCES AUTORISÉES (BILINGUES EN / FR)
* 🇬🇧 **Architecture & Standards :** **PostGIS Official Docs** (`ST_VoronoiPolygons` & `ST_DWithin`), **Martin Kleppmann** (*Designing Data-Intensive Applications*), **OWASP MASVS / MASTG** & **GNU Bash Reference Manual**.
* 🇫🇷 **Francophones :** **IGN France** (*WGS 84*), **INRIA** (*Systèmes distribués temps réel*) & **ANSSI** (*Sécurité mobile et CI/CD*).

---

## 👥 6. ARCHITECTURE DES ESCOUADES INTER-MAJEURES & TEST DE CHARGE (1 000 CONNEXIONS)
* **Composition des Escouades (3 Apprenants) :** **1 Maj. A (AI & Context)** + **1 Maj. B (Big Data & Cloud)** + **1 Maj. C (Cybersécurité & DevSecOps)**.
* **Exigences de Production & Banc de Charge :** L'écosystème assemblé doit encaisser **1 000 connexions concurrentes** avec : routage Voronoï/GIST `< 5 ms`, bus CDC Realtime avec fermeture synchrone `< 250 ms` ($\ge 70\%$ économie trafic), agent IA/MCP/RAGAS `< 1.5 s` (`Faithfulness >= 0.85`), APK durcie (`score OWASP = 100 %`), pipeline GitHub Actions CI/CD + Terraform et ADR signé.

## 🏅 7. GRILLE OFFICIELLE DE CERTIFICATION DU JURY CTO (20 POINTS)
1. **Socle Collectif Inter-Majeures & Banc de Charge 1 000 Connexions (8 pts) :** Assemblage fluide, 0 erreur sous charge, fermeture synchrone des deals et qualité des *Pull Requests* / ADR.
2. **Contribution Technique de Spécialisation (8 pts) :** *Maj. A :* Pipeline Whisper + Levenshtein + `pgvector`/HNSW + MCP/RAGAS (`< 1.5 s`) | *Maj. B :* Topologie Voronoï/GIST (`< 5 ms`) + CDC WAL + Terraform IaC + OpenTelemetry | *Maj. C :* Reverse-engineering/Obfuscation APK + Coffre AEAD/Vault + Pentest API/OWASP `100 %` + SOC/SIEM.
3. **Grand Oral Individuel au Tableau (4 pts) :** Défense mathématique et architecturale devant le Jury CTO (Major RJ & Ingénieurs Invités) pour l'obtention du **Diplôme Final SWINTEL Academy (Bac+5 Équivalent Professionnel)**.
