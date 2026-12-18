# 🔬 LAB INTENSIF : TP 3.4 — LA « FONDERIE DU PERCEPTRON MATRICIEL (NUMPY PUR) »
## Département : Data, IA & Edge Systems — Projet Fil Rouge Swintel (Semestre 3)
## Module associé : Module 3.4 — Fondements Mathématiques et Algorithmiques des Réseaux de Neurones
## Durée : 4 heures cron (13h30 - 17h30) | Modalité : 100 % Individuel

---

## 🎯 1. CONTEXTE TERRAIN (ROUTEUR NEURONAL D'URGENCE, CAMP YABASSI)
À Camp Yabassi, le déclenchement systématique de la sirène d'urgence (`lib/swintel_radar.dart`) sur de simples demandes de prix fatigue les vendeurs. Vous devez entraîner **en Python / NumPy pur (interdiction stricte d'utiliser PyTorch, TensorFlow, Keras ou Scikit-Learn)** un réseau de neurones *Feedforward* à 2 couches capable de classer les alertes Swintel en 4 catégories d'intention (`PANNE_IMMOBILISANTE`, `DEVIS_COMPARATIF`, `CARROSSERIE`, `BRUIT_HORS_SUJET`), afin d'exporter ses poids vers l'Edge Function Deno.

---

## 🛠️ 2. VOTRE MISSION D'INGÉNIERIE (PYTHON / NUMPY PUR)
Codez de A à Z la propagation avant, la fonction de perte *Cross-Entropy* et la rétropropagation analytique du gradient par règle de dérivation des fonctions composées (*Chain Rule*).

### Étape 1 : Déploiement Cloud & Chargement des Tenseurs
1. Exécutez `seed_tp_3_4.sql` dans le **SQL Editor** de votre projet Supabase de test (`banc-essai-jour-3`).
2. Vérifiez que `SUPABASE_URL` et `SUPABASE_ANON_KEY` sont actives dans votre terminal IDX, puis ouvrez `tp_3_4_starter.py`.

### Étape 2 : Propagation Avant, Perte & Rétropropagation (`TODO 1` & `TODO 2`)
* **`TODO 1` (`forward_pass` & `cross_entropy_loss`) :** Implémenter $\mathbf{Z}_1 = \mathbf{X}\mathbf{W}_1 + \mathbf{b}_1$, $\mathbf{H} = \max(0, \mathbf{Z}_1)$ (ReLU), $\mathbf{Z}_2 = \mathbf{H}\mathbf{W}_2 + \mathbf{b}_2$ et $\hat{\mathbf{Y}} = \text{Softmax}_{\text{stable}}(\mathbf{Z}_2)$, puis calculer la perte moyenne $-\frac{1}{B}\sum_{b,k} Y_{b,k}\log(\hat{Y}_{b,k} + 10^{-12})$.
* **`TODO 2` (`backward_pass`) :** Calculer analytiquement $d\mathbf{Z}_2 = \frac{1}{B}(\hat{\mathbf{Y}} - \mathbf{Y})$, $d\mathbf{W}_2 = \mathbf{H}^\top d\mathbf{Z}_2$, $d\mathbf{b}_2 = \sum_b d\mathbf{Z}_{2,b}$, $d\mathbf{H} = d\mathbf{Z}_2 \mathbf{W}_2^\top$, $d\mathbf{Z}_1 = d\mathbf{H} \odot \mathbb{I}_{\mathbf{Z}_1 > 0}$, $d\mathbf{W}_1 = \mathbf{X}^\top d\mathbf{Z}_1$ et $d\mathbf{b}_1 = \sum_b d\mathbf{Z}_{1,b}$.

### Étape 3 : Gradient Checking, Convergence & Audit Cloud (`TODO 3`)
Dans `executer_entrainement_et_audit()`, vérifiez vos gradients analytiques par différences finies centrées ($\varepsilon = 10^{-6}$, erreur relative **$< 10^{-6}$**), entraînez le réseau sur 400 époques (perte **$< 0.05$**, précision **$100\%$**) et journalisez les métriques dans `public."AuditPerceptronSwintel"`.

---

## 📁 3. FICHIERS MIS À DISPOSITION
* `seed_tp_3_4.sql` : Script SQL créant `public."DatasetUrgencesYabassi"` (8 vecteurs labellisés) et `public."AuditPerceptronSwintel"`.
* `tp_3_4_starter.py` : Squelette Python/NumPy pur contenant les zones `TODO 1`, `TODO 2` et `TODO 3` à compléter (`python3 tp_3_4_starter.py`).

---

## ⚖️ 4. CRITÈRES DE RECETTE TECHNIQUE (17H15 PILE)
1. **Rétropropagation & Gradient Checking NumPy Pur (7 pts) :** Aucun framework ML importé ; erreur relative entre gradient analytique et numérique strictement inférieure à **$10^{-6}$**.
2. **Convergence & Audit Cloud (`AuditPerceptronSwintel`) (7 pts) :** Perte *Cross-Entropy* finale **$< 0.05$**, précision **$100\%$** sur le jeu Swintel et ligne insérée dans `public."AuditPerceptronSwintel"`.
3. **Rigueur et Défense Orale (6 pts) :** Démonstration au tableau de la règle de dérivation des fonctions composées (*Chain Rule*), du produit d'Hadamard sur ReLU et de la stabilisation numérique de Softmax.

---

## 📚 5. RESSOURCES AUTORISÉES (BILINGUES EN / FR)
* 🇬🇧 **Universités & Livres :** **Stanford CS231n** (*Backpropagation & Neural Networks*), **CMU 10-701** (*Introduction to Machine Learning*), **Goodfellow, Bengio & Courville** (*Deep Learning*, MIT Press) & **NumPy Reference Manual**.
* 🇫🇷 **Francophones :** **INRIA / École Polytechnique** (*Optimisation différentiable et réseaux de neurones profonds*) & **Collège de France** (*Mathématiques de l'apprentissage profond*).
* 🤖 **Copilote IA :** Autorisé pour la vérification syntaxique, mais toute incapacité à justifier les dérivées partielles entraînera l'invalidation du TP.
