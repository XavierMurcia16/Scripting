#!/bin/bash
#Creator: Xavier Murcia
#Version:1.2

for dir in "$@"
do
	if [ -d "$dir" ]; then
		echo "Aquest és l'espai que ocupa el directori"
		du -sh $dir

	else
		echo $dir "no és un directori o no existeix"
	fi
done
