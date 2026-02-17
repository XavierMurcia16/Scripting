#!/bin/bash
#Creator: Xavier Murcia
#Version: 2.0
echo "Introdueix la nota"
read nota

#Verifiquem si no es un numero senser, és menor que 0 o major que 10, donará el error.
if [[ ! $nota =~ ^[0-9]+$ ]] || [ $nota -lt 0 ] || [ $nota -gt 10 ]; then
	echo "Error: la nota ha de ser entre 0 i 10."
	exit 1 
fi
#Classifiquem les calificacions:
if [ $nota -ge 0 ] && [ $nota -le 2 ]; then
	echo "La nota és una D"
elif [ $nota -ge 3 ] && [ $nota -le 4 ]; then
	echo "La nota és una C-"
elif [ $nota -ge 5 ] && [ $nota -le 6 ]; then
        echo "La nota és una C+"
elif [ $nota -ge 7 ] && [ $nota -le 8 ]; then
        echo "La nota és una B+"
elif [ $nota -ge 9 ] && [ $nota -le 10 ]; then
        echo "La nota és una A"
fi
