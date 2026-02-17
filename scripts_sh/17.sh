#!/bin/bash
#Author:Xavier Murcia
#Version: 1.0

if [ $EUID -eq 0 ]; then
	echo "Ets el root"
	else
	echo "No ets el root"
fi
