#!/bin/bash
#Creator: Xavier Murcia
#Version:1.1


if [ "$#" -ne 1 ]; then
	echo "Error: només pots passar un paràmetre"
	echo "Ús: ./8.sh nom_directori"
	exit 1
fi

if [ -d "$1" ]; then
	echo "El contingut del directori "$1 'és:'
	ls $1
else
	echo $1 "no és un directori."
fi
