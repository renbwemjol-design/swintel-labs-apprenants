# 🔬 LAB INTENSIF : TP 2.3 — LE « SNIPER D'AUDIO ORPHELIN ET NETTOYEUR DE CACHE »
## Département : Data, IA & Edge Systems — Projet Fil Rouge Swintel (Semestre 2)
## Module associé : Module 2.3 — Résilience des Flux Multimédias et Image Fallbacks
## Durée : 4 heures cron (13h30 - 17h30) | Modalité : 100 % Individuel

---

## 🎯 1. CONTEXTE TERRAIN (PRE-LOAD AUDIO SUR RÉSEAU INSTABLE, DOUALA)
Dans `lib/alerte_flash_vendeur.dart`, le bouton central pré-charge le fichier vocal du client (`setUrl(widget.audioUrl, preload: true)`). Si un gérant quitte brusquement l'écran (`Navigator.pop`) pendant le téléchargement d'un fichier lourd (2,4 Mo en 3G lente), un flux non annulé continue de consommer la bande passante et laisse des tampons en RAM (*Memory Leak*). Vous devez couper le flux à la milliseconde près et vider le cache mémoire.

---

## 🛠️ 2. VOTRE MISSION D'INGÉNIERIE (DART STREAMS & RAM CLEANUP)
Vous devez implémenter un gestionnaire de flux audio chunked en Dart capable d'interrompre instantanément l'abonnement (`StreamSubscription.cancel()`) et de purger le tampon RAM (`0 octet` résiduel) dès que l'écran se ferme.

### Étape 1 : Déploiement Cloud & Injection des Flux Tests
1. Ouvrez votre projet Supabase et exécutez `seed_tp_2_3.sql` dans le **SQL Editor**.
2. Vérifiez que `SUPABASE_URL` et `SUPABASE_ANON_KEY` sont actives dans votre terminal IDX, puis ouvrez `tp_2_3_starter.dart`.

### Étape 2 : Stream Chunked & Coupure Étanche (`TODO 1` & `TODO 2`)
* **`TODO 1` (`genererFluxAudioChunked`) :** Émettre 10 paquets de `(tailleKo * 1024) ~/ 10` octets espacés de `dureeMs ~/ 10` millisecondes via `async*` / `yield`.
* **`TODO 2` (`telechargerAvecSniperRam`) :** Écouter le stream avec `subscription = stream.listen(...)`. Si `delaiFermetureMs != null`, déclencher un `Timer` qui appelle `await subscription.cancel()`, vide le tampon `bufferRam.clear()` (`ram_residuelle_octets = 0`) et retourne le statut `'FLUX_AVORTE_NETTOYE'` (sinon `'TELECHARGEMENT_TERMINE'`).

### Étape 3 : Traçabilité Cloud & Audit RAM (`TODO 3`)
Dans `executerAuditSniperAudio()`, lisez `public."FluxAudioAlertes"`, exécutez `telechargerAvecSniperRam(...)` sur les 3 flux et insérez le bilan (`boutique`, `octets_telecharges`, `ram_residuelle_octets`, `statut_flux`) dans `public."AuditLiberationFluxAudio"`.

---

## 📁 3. FICHIERS MIS À DISPOSITION
* `seed_tp_2_3.sql` : Script SQL créant `public."FluxAudioAlertes"` (3 scénarios réseau) et `public."AuditLiberationFluxAudio"`.
* `tp_2_3_starter.dart` : Programme Dart contenant les zones `TODO 1`, `TODO 2` et `TODO 3` à compléter et exécuter via `dart run tp_2_3_starter.dart`.

---

## ⚖️ 4. CRITÈRES DE RECETTE TECHNIQUE (17H15 PILE)
1. **Coupure de Flux & Purge RAM Zéro Fuite (6 pts) :** Le flux 1 (120 Ko) se termine (`TELECHARGEMENT_TERMINE`) tandis que les flux 2 et 3 sont coupés dès la fermeture de l'écran (`FLUX_AVORTE_NETTOYE`) avec `ram_residuelle_octets = 0`.
2. **Traçabilité Cloud (`AuditLiberationFluxAudio`) (6 pts) :** Les **3 audits** sont enregistrés dans `public."AuditLiberationFluxAudio"`.
3. **Rigueur et Défense Orale (8 pts) :** Explication de `StreamSubscription.cancel()`, de `dispose()` sur `AudioPlayer` et de `cacheWidth` sur `Image.network`.

---

## 📚 5. RESSOURCES AUTORISÉES (BILINGUES EN / FR)
* 🇬🇧 **Universités & Livres :** **Carnegie Mellon University 15-441** (*Multimedia Streaming Protocols*), **MIT OpenCourseWare** (*Mobile Systems Engineering*) & **Flutter Performance Docs**.
* 🇬🇧 **Docs :** **Official `just_audio` Lifecycle Docs** (`dispose()`, `stop()`) & **Dart Asynchronous Streams (`StreamSubscription.cancel`)**.
* 🇫🇷 **Francophones :** **INRIA / CNAM** (*Réseaux Multimédias et Gestion Mémoire*) & **Documentation Flutter FR**.
* 🤖 **Copilote IA :** Autorisé pour la vérification syntaxique, mais toute incapacité à justifier le code entraînera l'invalidation du TP.
