#!/bin/bash
#Author: Xavier Murcia
#Version: 1.0

#grep amb -qi (quiet ignore-case)
grep -qi "messi" /etc/passwd && echo "Messi és un usuari existent al sistema" ||echo "L'usuari messi no existeix"
