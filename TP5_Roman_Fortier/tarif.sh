#!/bin/bash


fichier_inser="proprietaire/tarif.txt"
fichier_html="www/tarif.html"
TITRE="Tarifs des services"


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

    <div class="card" style="padding: 30px;">
EOF



sed 's/&/\&amp;/g; s/</\&lt;/g; s/>/\&gt;/g; s/^/<p>/; s/$/<\/p>/' "$fichier_inser" >> "$fichier_html"


echo " 
</body> </html>" >> "$fichier_html"


echo "Fichier HTML creer : $fichier_html"