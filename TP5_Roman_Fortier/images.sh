#!/bin/bash




DOSSIER_IMAGES="www/images"
DOSSIER_VIGNETTES="www/vignettes"



# Boucle pour verifier si l'image est dans le dossier
for image in proprietaire/galerie/*.jpg; 
do
    nom_fichier=$(basename "$image")

    # Créer les chemins pour les nouveux fichiers
    chemin_fichier="$DOSSIER_IMAGES/$nom_fichier"
    vignette_fichier="$DOSSIER_VIGNETTES/$nom_fichier"

    # Convertit les images
    convert "$image" -resize 300x200 "$vignette_fichier"
    convert "$image" -resize 1333x1000 "$chemin_fichier"

    # Optimise les images
    jpegoptim -s -m80 --all-progressive "$vignette_fichier"
    jpegoptim -s -m80 --all-progressive "$chemin_fichier"


    echo "Image traité : $nom_fichier"
done
echo "Toutes les images ont été traitées."

