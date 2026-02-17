#AUTHOR: Xavier Murcia
#VERSION: 1.0

$param = $args[0]

if (Test-Path $param -PathType Container){
    Write-Host "Aquest es el contingut del directori"
    ls $param
}
elseif (Test-Path $param -PathType Leaf){
    Write-Host "$param És un arxiu"
    exit 1
}
else {
    Write-host "el directori espeficat no existeix o la ruta es incorrecte"
    exit 2
}