#!/bin/bash



# Definion de codes couleur
ERROR_COLOR="\033[31m"
SUCCESS_COLOR="\033[32m"
RESET_COLOR="\033[0m"
Noir="\033[30m"
Rouge="\033[31m"
Vert="\033[32m"
Jaune="\033[33m"
Bleu="\033[34m"
Magenta="\033[35m"
Cyan="\033[36m"
Blanc="\033[37m"
Fond_Noir="\033[40m"
Fond_Rouge="\033[41m"
# Cas d'erreur
echo -e "${ERROR_COLOR}[ECHEC]${RESET_COLOR} Fichier inconnu"
# Cas de succes
echo -e "${SUCCESS_COLOR}[ OK ]${RESET_COLOR} Traitement OK"


# Cas d'erreur
echo -e "${Bleu}[test1]${RESET_COLOR} ${Cyan}[Cyan]${RESET_COLOR}"
# Cas de succes
echo -e "${Fond_Rouge}[test2]${RESET_COLOR} ${Jaune}[Jaune]${RESET_COLOR}"


