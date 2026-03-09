#!/bin/bash

TACHES_FILE="taches.csv"

if [ ! -f "$TACHES_FILE" ]; then
    echo "Erreur : Le fichier $TACHES_FILE est introuvable."
    exit 1
fi


TACHES_TRIEES=$(sort -t';' -k5,5 -k6,6r "$TACHES_FILE")

jour_actuel=1
heure_max=8
heures_cumul=0
pas_possible=0



while IFS=";" read NOM PRIORITE DUREE CATEGORIE DATE STATUS || [ -n "$NOM" ]
    do

    DUREE_NUM=$(echo $DUREE | sed 's/h//g')

    if (( heures_cumul + DUREE_NUM > heure_max )); then
        jour_actuel=$(( jour_actuel + 1 ))
        heures_cumul=0
    fi

    echo "Jour $jour_actuel: Tache '$NOM' (Duree: $DUREE, Priorite: $PRIORITE, Categorie: $CATEGORIE, Date: $DATE, Status: $STATUS)"
    
done < "$TACHES_TRIEES"

    


