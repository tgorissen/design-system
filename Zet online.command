#!/bin/bash
# Zet het designsysteem online (GitHub Pages). Dubbelklikken volstaat.
cd "$(dirname "$0")" || exit 1
echo "Gewijzigde bestanden:"
git status --short
VERSIE=$(sed -n 's/.*designsystem \(v[0-9.]*\).*/\1/p' documenten.css | head -1)
git add -A
git diff --cached --quiet || git commit -q -m "$VERSIE: bijgewerkt designsysteem"
if git push; then
  echo
  echo "Klaar. $VERSIE staat binnen een à twee minuten online."
else
  echo
  echo "Niet gelukt. Er is niets online veranderd."
fi
read -n 1 -s -r -p "Druk op een toets om te sluiten."
