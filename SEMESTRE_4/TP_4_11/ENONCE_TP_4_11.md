# ⚡ LAB INTENSIF : TP 4.11 — LA SENTINELLE CDC ULTRA-RAPIDE (FILTRES DE CANAUX)
## Département : Data, IA & Edge Systems — Projet Fil Rouge Swintel (Semestre 4)
## Module associé : Module 4.2 — Architectures Événementielles, CDC & Réplication Logique
## Durée : 4 heures cron (13h30 - 17h30) | Modalité : 100 % Individuel

---

## 🎯 1. CONTEXTE TERRAIN (ÉCONOMIE DE BANDE PASSANTE MOBILE 3G/4G À DOUALA)
Dans `lib/moteur_courtage.dart` et `lib/swintel_radar.dart`, l'écoute non filtrée de la table `Alertes` diffuse chaque mutation du Write-Ahead Log (WAL) vers tous les terminaux connectés — y compris les clôtures, annulations et ruptures de stock. Vous devez déployer une sentinelle CDC sélective ne poussant au mobile un payload que si `statut_alerte` vaut **`'en_attente'`** ou commence par **`'reponse_'`** (y compris la variante accentuée **`'réponse_'`**), réduisant le trafic réseau mobile d'au moins **`70 %`**.

---

## 🛠️ 2. VOTRE MISSION D'INGÉNIERIE (FILTRAGE CDC, STREAM THROTTLING & AUDIT CLOUD)
Complétez `tp_4_11_starter.ts` (Deno / TypeScript) pour implémenter et valider le routeur CDC :
* **`TODO 1` (Prédicat de Filtrage CDC Sélectif) :** Implémenter `estMutationEligible(statutAlerte: string): boolean` acceptant uniquement `'en_attente'`, `'reponse_*'` et `'réponse_*'`, et rejetant `'cloture'`, `'echec_stock'` et `'annule'`.
* **`TODO 2` (Souscription Realtime & Mesure d'Économie de Trafic) :** Interroger les 10 mutations de `public."Alertes"` via PostgREST, appliquer le filtre CDC et vérifier une réduction de trafic **$\ge 70\%$**.
* **`TODO 3` (Audit Cloud & Horodatage) :** Enregistrer le bilan (`total_mutations`, `mutations_transmises`, `reduction_trafic_pct`) dans `public."AuditCdcSwintel"`.

---

## 📁 3. FICHIERS MIS À DISPOSITION
* `seed_tp_4_11.sql` : Script SQL créant `public."Alertes"` (10 mutations mixtes : 3 éligibles et 7 terminales), `public."AuditCdcSwintel"` et activant la publication `supabase_realtime`.
* `tp_4_11_starter.ts` : Squelette Deno/TypeScript autonome contenant les zones `TODO 1`, `TODO 2` et `TODO 3` à exécuter avec `deno run --allow-net --allow-env`.

---

## ⚖️ 4. CRITÈRES DE RECETTE TECHNIQUE (17H15 PILE)
1. **Exactitude du Filtre CDC Sélectif (7 pts) :** Exactement **3 événements** transmis (`'en_attente'`, `'reponse_Ets_Kamga'`, `'réponse_Auto_Akwa'`) et **7 événements** bloqués (`0` faux positif, `0` faux négatif).
2. **Gain Bande Passante $\ge 70\%$ & Audit Cloud (7 pts) :** Taux de réduction exact de **`70.0 %`** (`7 / 10` trames économisées) enregistré dans `public."AuditCdcSwintel"` en moins de `150 ms`.
3. **Défense Orale & Architecture WAL (6 pts) :** Démonstration au tableau du cheminement Write-Ahead Log (`pg_wal`) $\to$ décodeur logique `pgoutput` $\to$ Supabase Realtime $\to$ WebSocket mobile.

---

## 📚 5. RESSOURCES AUTORISÉES (BILINGUES EN / FR)
* 🇬🇧 **Ouvrages & Docs :** **Martin Kleppmann** (*Designing Data-Intensive Applications*, Chapitre 11 : *Stream Processing & Change Data Capture*), **IETF RFC 6455** (*The WebSocket Protocol*) & **Supabase Realtime Official Docs** (*Postgres Changes & Server-Side Filters*).
* 🇫🇷 **Francophones :** **INRIA** (*Systèmes événementiels distribués et réplication logique*) & **Documentation PostgreSQL FR** (*Journalisation WAL et décodage logique `pgoutput`*).
