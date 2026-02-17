#!/bin/bash
#Author: Xavier Murcia
#Version: 1.0

echo "Llista d'usuaris accessibles:"
grep -E "/bin/bash$|/bin/sh$" /etc/passwd | cut -d: -f1

echo "Echo selecciona un usuari:"
read seleccio

su $seleccio
