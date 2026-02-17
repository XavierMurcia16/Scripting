#AUTHOR: Xavier Murcia
#VERSION: 1.0

$param = $args[0]

if (Test-Path $param -PathType Container){
    Write-Host "És un directori"
}
elseif (Test-Path $param -PathType Leaf){
    Write-Host "És un arxiu"
}
else {
    Write-Host "No existeix o ruta incorrecte"
}