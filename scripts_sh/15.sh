#!/bin/bash
#Author: Xavier Murcia
#Version: 2.0

#Definim variables per facilitar la construcció de la comanda tar
data=$(date +%F)
nom=$(basename "$1")
backup="$2/backup_"$nom"_"$data".tar.gz"

if [ ! -e "$1" ];then
	echo "L'arxiu o directori a comprimir no existeix"
	exit 2
	else
		if [ ! -d "$2" ];then
			echo "La ruta de sortida no existeix o no es un directori"
			exit 1
			else
				echo "Backup de $nom exitós, localitzat a $2"
				tar -czf $backup $1
		fi
fi
