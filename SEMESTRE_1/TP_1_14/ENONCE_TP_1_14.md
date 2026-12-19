# 🛡️ LAB INTENSIF : TP 1.14 — LE VERROU RLS MULTI-TENANT & TESTS D'INTÉGRATION
## Département : Data, IA & Edge Systems — Projet Fil Rouge Swintel (Semestre 1)
## Module associé : Module 1.16 — Cloisonnement RLS Multi-Rôles (Anti-IDOR) & Tests Automatisés
## Durée : 4 heures cron (13h30 - 17h30) | Modalité : 100 % Individuel

---

## 🎯 1. CONTEXTE TERRAIN (PREVENTION DES ÉLÉVATIONS DE PRIVILÈGES IDOR ENTRE COURTIERS)
Sur le terrain à Camp Yabassi (Douala), plusieurs courtiers émettent simultanément des demandes de pièces dans `public."Alertes"`. Sans politique **Row Level Security (`RLS`)** granulaire, un courtier malveillant (`courtier_akwa`) connaissant l'UUID d'une alerte émise par `courtier_kamga` pourrait envoyer une requête `PATCH /rest/v1/Alertes` pour l'annuler ou détourner la transaction. Vous devez valider l'étanchéité de la politique RLS et automatiser une suite de tests d'intégration non régressifs.

---

## 🛠️ 2. VOTRE MISSION D'INGÉNIERIE (SUITE DE TESTS D'INTRUSION & NON-RÉGRESSION)
Complétez `tp_1_14_starter.ts` (Deno / TypeScript) pour exécuter 3 assertions automatisées :
* **`TEST 1` (Tentative IDOR Croisée — Doit échouer) :** En s'authentifiant avec l'en-tête `x-courtier-id: courtier_akwa`, tenter un `PATCH` sur l'alerte de `courtier_kamga` (`11111111-1111-1111-1111-111111111111`) et prouver que **`0` ligne** est modifiée.
* **`TEST 2` (Mise à Jour Légitime — Doit réussir) :** Avec `x-courtier-id: courtier_kamga`, mettre à jour sa propre alerte vers `'cloture'` et prouver que **`1` ligne** est modifiée.
* **`TEST 3` (Bilan & Assertion Globale) :** Lever une erreur bloquante (`Deno.exit(1)`) si l'un des deux tests échoue.

---

## 📁 3. FICHIERS MIS À DISPOSITION
* `seed_tp_1_14.sql` : Script SQL créant `public."Alertes"` avec activation `RLS` et politique `isolation_update_courtier`.
* `tp_1_14_starter.ts` : Squelette Deno/TypeScript contenant les zones `TEST 1`, `TEST 2` et `TEST 3` à exécuter avec `deno run --allow-net --allow-env`.

---

## ⚖️ 4. CRITÈRES DE RECETTE TECHNIQUE (17H15 PILE)
1. **Blocage IDOR Prouvé (7 pts) :** La tentative de `courtier_akwa` sur l'alerte de `courtier_kamga` retourne un tableau vide (`0` ligne modifiée).
2. **Mise à Jour Légitime & Assertion (7 pts) :** `courtier_kamga` modifie bien sa propre alerte (`1` ligne retournée) et la suite de tests quitte avec le code `0`.
3. **Défense Orale & Architecture RLS (6 pts) :** Explication au tableau de la différence entre `GRANT` et `CREATE POLICY ... USING` vs `WITH CHECK`.

---

## 📚 5. RESSOURCES AUTORISÉES (BILINGUES EN / FR)
* 🇬🇧 **Documentation & Standards :** **PostgreSQL Official Docs** (*Row Security Policies*) & **OWASP API Security Top 10** (*API1: Broken Object Level Authorization — IDOR*).
* 🇫🇷 **Francophones :** **ANSSI** (*Recommandations pour le cloisonnement des données multi-locataires*) & **Documentation PostgreSQL FR** (*Politiques de sécurité au niveau des lignes*).
