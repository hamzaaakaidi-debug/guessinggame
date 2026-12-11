#!/usr/bin/env bash
# guessinggame.sh - Devinez le nombre de fichiers du repertoire actuel

# Compte les fichiers (non caches) du repertoire actuel
function count_files {
    local total=$(ls -1 | wc -l)
    echo $total
}

# Verifie que la saisie est un entier positif
function is_number {
    [[ $1 =~ ^[0-9]+$ ]]
}

correct=$(count_files)
guess=-1

echo "Bienvenue dans le jeu de devinettes !"

while [[ $guess -ne $correct ]]
do
    echo "Combien de fichiers se trouvent dans le repertoire actuel ?"
    read guess

    if ! is_number "$guess"
    then
        echo "Veuillez entrer un nombre entier valide."
        guess=-1
        continue
    fi

    if [[ $guess -lt $correct ]]
    then
        echo "Votre estimation est trop basse. Essayez encore."
    elif [[ $guess -gt $correct ]]
    then
        echo "Votre estimation est trop haute. Essayez encore."
    fi
done

echo "Felicitations ! Il y a bien $correct fichiers dans ce repertoire."
