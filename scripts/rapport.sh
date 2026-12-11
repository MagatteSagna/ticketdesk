#!/usr/bin/env bash
# rapport.sh — résume un dossier du dépôt.
# Usage : ./scripts/rapport.sh <dossier>
# Codes : 0 ok, 2 mauvais usage ou dossier introuvable.
set -euo pipefail

if [[ $# -ne 1 ]]; then
  echo "Usage : $0 <dossier>" >&2
  exit 2
fi

dossier="$1"
if [[ ! -d "$dossier" ]]; then
  echo "Dossier introuvable : $dossier" >&2
  exit 2
fi

sortie="rapport-$(date +%F).txt"

{
  echo "Rapport du dossier $dossier"
  for f in "$dossier"/*.py; do
    [[ -e "$f" ]] || continue
    echo "$(basename "$f") : $(wc -l < "$f") lignes"
  done
  if git -C "$dossier" rev-parse --is-inside-work-tree > /dev/null 2>&1; then
    if [[ -z "$(git -C "$dossier" status --porcelain)" ]]; then
      echo "Dépôt propre"
    else
      echo "Modifications non commitées"
    fi
  else
    echo "Dossier hors dépôt Git"
  fi
} > "$sortie"

cat "$sortie"
