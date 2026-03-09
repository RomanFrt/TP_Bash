#!/bin/bash

fichier_inser="proprietaire/avis.txt"
fichier_html="www/avis.html"
TITRE="Avis"


# Creation de l'HTML avec cat (en bloc avec EOF)
cat <<EOF > "$fichier_html"
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>$TITRE</title>
    <link rel="stylesheet" href="style.css">
    <style>
        body { font-family: sans-serif; max-width: 800px; margin: 2rem auto; padding: 1rem; }
        p { margin-bottom: 1rem; line-height: 1.6; }
    </style>
</head>
<body>
    <div class="container">
    <h1>$TITRE</h1>

    <div class="card" style="padding: 20px; margin-bottom: 20px;">
EOF


# On trie le fichier en fonction des -
while read ligne
do

    ligne_brute=$(echo "$ligne" | sed 's/^[[:space:]]*//;s/[[:space:]]*$//')

    if [[ "$ligne_brute" == -* ]]; then
        echo "<div class='signature'>$ligne_brute</div>" >> "$fichier_html"
        echo "<br/>" >> "$fichier_html"
    else
        echo "<p>$ligne_brute</p>" >> "$fichier_html"
    fi
done < "$fichier_inser"


echo " 
</body> </html>" >> "$fichier_html"


echo "Fichier HTML creer : $fichier_html"