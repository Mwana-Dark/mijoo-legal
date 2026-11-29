#!/bin/zsh
# Remplace l'e-mail de contact et l'éditeur dans les pages ET dans l'app, en une fois.
# Usage : ./remplir.sh "mijoo.contact@exemple.fr" "Prénom Nom (ou entreprise, SIRET)"
set -euo pipefail
[[ $# -eq 2 ]] || { echo "Usage : $0 <email> <éditeur>"; exit 1; }
EMAIL="$1"; EDITEUR="$2"
ICI="${0:A:h}"
APP="$ICI/../mijoo/src/constants/liens.ts"
for f in "$ICI"/*.html; do
  EMAIL="$EMAIL" EDITEUR="$EDITEUR" perl -pi -e 's/A_REMPLACER\@mijoo\.invalid/$ENV{EMAIL}/g; s/__EDITEUR__/$ENV{EDITEUR}/g' "$f"
done
EMAIL="$EMAIL" perl -pi -e 's/A_REMPLACER\@mijoo\.invalid/$ENV{EMAIL}/g' "$APP"
if grep -rq -e 'A_REMPLACER' -e '__EDITEUR__' "$ICI"/*.html "$APP"; then echo "Il reste un trou"; exit 1; fi
echo "OK : e-mail et éditeur remplis."
