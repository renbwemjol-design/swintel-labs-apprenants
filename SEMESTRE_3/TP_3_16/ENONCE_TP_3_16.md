# 🤖 LAB INTENSIF : TP 3.16 — ORCHESTRATEUR MCP STRUCTURÉ & SENTINELLE RAGAS
## Département : Data, IA & Edge Systems — Projet Fil Rouge Swintel (Semestre 3 — Majeure A)
## Module associé : Module 3.5 — LLMs Structurés, Tool Calling / MCP & Évaluation Quantitative RAGAS
## Durée : 4 heures cron (13h30 - 17h30) | Modalité : 100 % Individuel

---

## 🎯 1. CONTEXTE TERRAIN (ZÉRO HALLUCINATION SUR LES PRIX ET STOCKS AUTOMOBILES)
En production à Douala, un agent IA conversant avec un courtier ne doit jamais inventer un prix ou une disponibilité de pièce détachée. Il doit exécuter un appel déterministe **Model Context Protocol (`MCP`)** validé par schéma JSON strict, puis soumettre sa réponse à un **évaluateur RAGAS** mesurant la fidélité (*Faithfulness* $\ge 0.85$) et la pertinence (*Answer Relevance* $\ge 0.80$).

---

## 🛠️ 2. VOTRE MISSION D'INGÉNIERIE (VALIDATION JSON SCHEMA, MCP & AUDIT RAGAS)
Complétez `tp_3_16_starter.ts` (Deno / TypeScript) pour sécuriser l'appel d'outil et certifier la réponse :
* **`TODO 1` (Validation JSON Schema du Tool Call MCP) :** Vérifier que la charge utile d'appel d'outil contient `tool === "chercher_piece_swintel"`, une `marque` non vide et un `rayon_km <= 5`.
* **`TODO 2` (Évaluation RAGAS Anti-Hallucination) :** Calculer `verdict_ragas` (`"CERTIFIE_SANS_HALLUCINATION"` si `faithfulness >= 0.85 && answer_relevance >= 0.80`, sinon `"REJETE_HALLUCINATION"`).
* **`TODO 3` (Télémétrie Cloud) :** Insérer `{ outil_appele, faithfulness, answer_relevance, verdict_ragas }` dans `public."AuditMcpRagas"`.

---

## 📁 3. FICHIERS MIS À DISPOSITION
* `seed_tp_3_16.sql` : Script SQL créant la table d'audit `public."AuditMcpRagas"`.
* `tp_3_16_starter.ts` : Squelette Deno/TypeScript contenant les zones `TODO 1`, `TODO 2` et `TODO 3` à exécuter avec `deno run --allow-net --allow-env`.

---

## ⚖️ 4. CRITÈRES DE RECETTE TECHNIQUE (17H15 PILE)
1. **Validation JSON Schema MCP (7 pts) :** Rejet de toute requête hors périmètre (`rayon_km > 5` ou marque vide) avant exécution.
2. **Sentinelle RAGAS & Télémétrie (7 pts) :** Classification exacte `"CERTIFIE_SANS_HALLUCINATION"` (`faithfulness: 0.94`, `answer_relevance: 0.91`) et insertion confirmée dans `public."AuditMcpRagas"`.
3. **Défense Orale & Architecture MCP/RAGAS (6 pts) :** Explication au tableau de la séparation entre raisonnement LLM et exécution déterministe d'outil MCP, ainsi que du calcul des métriques RAGAS.

---

## 📚 5. RESSOURCES AUTORISÉES (BILINGUES EN / FR)
* 🇬🇧 **Documentation & Standards :** **Model Context Protocol (MCP) Specification**, **RAGAS Framework Documentation** (*Faithfulness & Answer Relevance*) & **JSON Schema Standard**.
* ��🇷 **Francophones :** **INRIA** (*Évaluation et fiabilité des grands modèles de langage*) & **ANSSI** (*Recommandations de sécurité pour les systèmes d'IA générative*).
