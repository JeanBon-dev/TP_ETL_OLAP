#!/bin/sh
# Lance toutes les requêtes du TP en mode texte et enregistre les résultats dans tp/resultats/.
# À lancer depuis le dossier racine :   sh tp/lancer_tout.sh
mkdir -p tp/resultats
for f in tp/requete_*.mdx; do
  nom=$(basename "$f" .mdx)
  echo "=== $nom"
  sh run.sh -p tp/tp.properties -f "$f" > "tp/resultats/$nom.txt" 2>&1
  if grep -q "Mondrian Error" "tp/resultats/$nom.txt"; then
    echo "   ERREUR -> voir tp/resultats/$nom.txt"
  else
    echo "   OK ($(grep -c '^Row' "tp/resultats/$nom.txt") cellules)"
  fi
done
