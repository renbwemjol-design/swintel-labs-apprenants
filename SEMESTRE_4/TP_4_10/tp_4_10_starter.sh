#!/usr/bin/env bash
# TODO 1 : Activer le mode strict Bash (set -euo pipefail), vérifier SUPABASE_URL et SUPABASE_ANON_KEY
# sans jamais afficher leurs valeurs, et purger build_ci/ et swintel.tar.gz*

# TODO 2 : Générer l'artefact durci dans build_ci/, créer l'archive swintel.tar.gz avec tar -czf
# et calculer son empreinte SHA256 (64 caractères) et sa taille en octets

# TODO 3 : Envoyer { version_release, archive_nom, empreinte_sha256, taille_octets, statut_pipeline }
# via curl POST sur "${SUPABASE_URL}/rest/v1/AuditDeploiementCiCd" et afficher le bilan
