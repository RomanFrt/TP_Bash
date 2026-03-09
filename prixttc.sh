#!/bin/bash


echo "Entrez le PRIX HT : " 
read PRIXHT
echo "Entrez la QUANTITE : " 
read QUANTITE
echo "Entrez la TVA (ex: 20) : " 
read TVA


export PRIXHT
export QUANTITE
export TVA

echo "-----------------------------------"
echo "Lancement du programme Python"

TOTALTTC=$(python3 exo19.py)

echo "-----------------------------------"
echo "Voici la valeur totale : $TOTALTTC"