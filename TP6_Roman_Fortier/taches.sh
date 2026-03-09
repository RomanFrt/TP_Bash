#!/bin/bash


taches_FILE="taches.csv"


function add_tache {
    echo "Entrez le nom de la tache: "
    read param1
    echo "Entrez la priorite de la tache: "
    read param2
    echo "Entrez la duree de la tache: "
    read param3
    echo "Entrez la categorie de la tache: "
    read param4
    echo "Entrez la date de la tache: "
    read param5
    echo "Entrez le statut de la tache: "
    read param6
    if [ -z "$param1" ] || [ -z "$param2" ] || [ -z "$param3" ] || [ -z "$param4" ] || [ -z "$param5" ] || [ -z "$param6" ]; 
    then
        echo "Erreur: Tous les champs doivent etre completes."
        return 1
    fi
    echo "$param1;$param2;$param3;$param4;$param5;$param6" >> "$taches_FILE"
    echo "Tache ajoutee."
}

function list_taches {
    if [ ! -f "$taches_FILE" ]; then
        echo "Aucune tache trouvee."
        return
    fi
    while IFS=";" read NOM PRIORITE DUREE CATEGORIE DATE STATUS || [ -n "$NOM" ]
    do
        echo "Nom: $NOM, Priorite: $PRIORITE, Duree: $DUREE, Categorie: $CATEGORIE, Date: $DATE, Status: $STATUS" 
    done < "$taches_FILE"
}

function modifier_tache {
    if [ ! -f "$taches_FILE" ]; then
        echo "Aucune tache trouvee."
        return
    fi

    echo "liste des taches: "


    while IFS=";" read NOM POUBELLE || [ -n "$NOM" ]
    do
        echo "Nom: $NOM"
    done < "$taches_FILE"

    temp_file=$(mktemp)
    
    echo "Entrez le nom de la tache a modifier: "
    read tache_a_modifier

    while IFS=";" read NOM PRIORITE DUREE CATEGORIE DATE STATUS || [ -n "$NOM" ]
    do
        
        if [ "$NOM" == "$tache_a_modifier" ]; then
        echo "quel champ voulez vous modifier ? (laisser vide pour ne pas modifier)"
        read champ_a_modifier < /dev/tty #Permet de lire depuis le terminal meme si l'entree standard est occupee
        case $champ_a_modifier in
            NOM|nom)
                echo "Entrez le nouveau nom: "
                read nouveau_nom < /dev/tty
                NOM=$nouveau_nom
                ;;
            PRIORITE|priorite)
                echo "Entrez la nouvelle priorite: "
                read nouvelle_priorite < /dev/tty
                PRIORITE=$nouvelle_priorite
                ;;
            DUREE|duree)
                echo "Entrez la nouvelle duree: "
                read nouvelle_duree < /dev/tty
                DUREE=$nouvelle_duree
                ;;
            CATEGORIE|categorie)
                echo "Entrez la nouvelle categorie: "
                read nouvelle_categorie < /dev/tty
                CATEGORIE=$nouvelle_categorie
                ;;
            DATE|date)
                echo "Entrez la nouvelle date: "
                read nouvelle_date < /dev/tty
                DATE=$nouvelle_date
                ;;
            STATUS|status)
                echo "Entrez le nouveau statut: "
                read nouveau_statut < /dev/tty
                STATUS=$nouveau_statut
                ;;
            *)
                echo "Champ invalide, veillez reessayer."
                ;;
        esac
        fi
        echo "$NOM;$PRIORITE;$DUREE;$CATEGORIE;$DATE;$STATUS" >> "$temp_file"
    done < "$taches_FILE"
    mv "$temp_file" "$taches_FILE"
    echo "Tache modifiee."
}

function trier_taches {
    if [ ! -f "$taches_FILE" ]; then
        echo "Aucune tache trouvee."
        return
    fi
    echo "Comment voulez-vous trier les taches ?"
    echo "1) Par statut"
    echo "2) Par date (croissant)"
    echo "3) Par date (decroissant) "
    read choix
    case $choix in
        1)
            sort -t ";" -k6,6 "$taches_FILE"
            ;;
        2)
            sort -t ";" -k5,5 "$taches_FILE"
            ;;
        3)
            sort -t ";" -k5,5r "$taches_FILE"
            ;;
        *)
            echo "Choix invalide."
            ;;
    esac
}


case $1 in
    add)
        shift
        add_tache "$*"
        ;;
    list)
        list_taches
        ;;
    modifier)
        modifier_tache
        ;;
    trier)
        trier_taches
        ;;
    *)
        echo "Commande invalide, mettre : $0 {add|list|modifier}"
        ;;
esac