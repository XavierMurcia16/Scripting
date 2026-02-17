#!/bin/bash
#Creator: Xavier Murcia
#Version: 1.0

if [ "$#" -ne 1 ]; then
	echo "Només pots passar un paràmetre"
	echo "Ús: ./7.sh nom_arxiu"
	exit 1
fi

if [ -f "$1" ]; then
	echo "$1 és un arxiu"
else
	echo "$1 no és un arxiu"
fi
