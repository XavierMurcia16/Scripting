#AUTHOR: Xavier Murcia
#VERSION: 1.0

$num1 = Read-Host "Inserte el primer valor"
$num2 = Read-Host "Inserte el segundo valor"

$suma = [int]$num1 + $num2
$resta = [int]$num1 - $num2
$multiplicacio = [int]$num1 * $num2
$divisio = [int]$num1 / $num2

Write-Host "El resultat de la suma: $suma"
Write-Host "El resultat de la resta: $resta"
Write-Host "El resultat de la multiplicacio: $multiplicacio"
Write-Host "El resultat de la divisio: $divisio"