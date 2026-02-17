#/bin/bash

#Creator: Xavier Murcia
#Version: 1.0

#llegim les variants
echo "Introdueix dos nombres"
echo "num1"
read num1
echo "num2"
read num2

#fem el cálcul
suma=$((num1 + num2))
resta=$((num1 - num2))
multiplicacio=$((num1 * num2))
divisio=$((num1 / num2))

#mostrem el resultat
echo "suma:$suma"
echo "resta:$resta"
echo "multiplicació:$multiplicacio"
echo "divisió:$divisio"
