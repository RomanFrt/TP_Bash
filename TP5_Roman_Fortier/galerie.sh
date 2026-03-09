#!/bin/bash



fichier_inser="proprietaire/galerie.txt"
fichier_html="www/galerie.html"
TITRE="Photos de la location"

Image_verif="www/vignettes"
Image_web="vignettes"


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
    <div class="gallery">
EOF


# Lecture du fichier ligne par ligne
while read ligne
do 

    # On enlève les espaces et les vides
    ligne_brute=$(echo "$ligne" | sed 's/^[[:space:]]*//;s/[[:space:]]*$//')

    if [ -z "$ligne_brute" ]; then
        continue
    fi

    # On verifie que l'image existe
    chemin_verif_image="$Image_verif/${ligne_brute}.jpg"


    #Si l'image existe
    if [ -f "$chemin_verif_image" ]; then

    image_en_attente="$ligne_brute"

    else


        # On ajoute l'image sur la page web
        echo "<div class='card'>" >> "$fichier_html"
        echo "<img src=\"$Image_web/${image_en_attente}.jpg\" title='"$ligne_brute"' alt='"$ligne_brute"' />" >> "$fichier_html"
        
        
        echo "
        </div> " >> "$fichier_html"
    fi

done < "$fichier_inser"


echo " 
</body> </html>" >> "$fichier_html"


echo "Fichier HTML creer : $fichier_html"







