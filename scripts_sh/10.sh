#!/bin/bash

echo "Introdueix la nota"
read nota

if [[ ! $nota =~ ^[0-9]+$ ]] || [ $nota -lt 0 ] || [ $nota -gt 10 ]; then
        echo "Error: la nota ha de ser entre 0 i 10."
        exit 1 
fi

case $nota in
	0|1|2)
	  echo " La nota és una D"
	  ;;
	3|4)
	  echo " La nota és una C-"
	  ;;
	5|6)
	  echo " La nota és una C+"
	  ;;
	7|8)
	  echo " La nota és una B"
	  ;;
	9|10) 
	  echo " La nota és una A"
	  ;;
esac
