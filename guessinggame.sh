#!/bin/bash
# guessinggame.sh - Devinez le nombre de fichiers du répertoire courant

# Compte les fichiers (hors sous-dossiers) du répertoire courant
count_files() {
    find . -maxdepth 1 -type f | wc -l
}

nb_files=$(count_files)
guess=-1

echo "Bienvenue dans le jeu de devinette !"
echo "Combien de fichiers se trouvent dans le répertoire courant ?"

while [[ $guess -ne $nb_files ]]
do
    read -p "Entrez votre estimation : " input

    # Vérifie que la saisie est un nombre entier
    if ! [[ $input =~ ^[0-9]+$ ]]
    then
        echo "Veuillez entrer un nombre entier positif."
        continue
    fi

    guess=$input

    if [[ $guess -lt $nb_files ]]
    then
        echo "Trop bas ! Essayez encore."
    elif [[ $guess -gt $nb_files ]]
    then
        echo "Trop haut ! Essayez encore."
    else
        echo "Félicitations ! Vous avez trouvé : il y a $nb_files fichiers."
    fi
done
