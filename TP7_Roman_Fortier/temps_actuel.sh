#!/bin/bash

BLEU="\033[1;34m"
VERT="\033[1;32m"
ROUGE="\033[1;31m"
JAUNE="\033[1;33m"
RESET="\033[0m"


FICHIER_JSON="meteo.json"


while true
do
    clear
    
    echo -e "${BLEU}=== Recuperation des donnees meteo ===${RESET}"
    if [ -f "$FICHIER_JSON" ]; then
        
        VILLE=$(cat $FICHIER_JSON | jq -r '.location.name')
        PAYS=$(cat $FICHIER_JSON | jq -r '.location.country')
        TEMP=$(cat $FICHIER_JSON | jq -r '.current.temp_c')
        COND=$(cat $FICHIER_JSON | jq -r '.current.condition.text')
        VENT=$(cat $FICHIER_JSON | jq -r '.current.wind_kph')
        HUMID=$(cat $FICHIER_JSON | jq -r '.current.humidity')
        DATE_HEURE=$(date "+%d/%m/%Y %H:%M:%S")

        echo -e "Dernière mise a jour script : $DATE_HEURE"
        echo "----------------------------------------"
        echo -e "Lieu : ${JAUNE}$VILLE, $PAYS${RESET}"
        echo -e "Temperature : ${COULEUR_TEMP}${TEMP}°C${RESET}"
        echo -e "Condition : ${VERT}$COND${RESET}"
        echo -e "Vent : ${VENT} km/h"
        echo -e "Humidite : ${HUMID}%"
        echo "----------------------------------------"
        echo -e "${JAUNE}Prochaine mise a jour dans 1 minute...${RESET}"

    else
        echo -e "${ROUGE}Erreur : Impossible de recuperer les donnees meteo.${RESET}"
    fi


    sleep 60

done