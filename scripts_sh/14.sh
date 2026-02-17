#!/bin/bash
#Creator: Xavier Murcia
#Version: 1.0
#llegeix el csv
while IFS="," read -r usuari shell home email
do
	#verifica si l'usuari existeix
	if id "$usuari" &>/dev/null;
	then
		echo "L'usuari $usuari ja existeix"
	else
		#crea l'usuari
		useradd -m -s $shell $usuari
	fi
done < "$1"
