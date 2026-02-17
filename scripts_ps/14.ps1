#AUTHOR: Xavier Murcia
#VERSION: 1.0

$path = $args[0]
$desti = $args[1]
$date = Get-Date -Format "yyyy-MM-dd"
#agafem el nom de la carpeta sense la ruta:
$name = Split-Path -path $path.TrimEnd('\') -Leaf
$backup = "backup_${name}_${date}.zip"
#Write-Host $backup
if (Test-Path $path -PathType Container) {
    if (Test-path $desti -PathType Container){
        if (Test-Path "$desti\$backup" -PathType Leaf){
            Write-Host "Error l'arxiu $backup ja existex a la ruta de destí"
            exit 2
        }
        else {
            Compress-Archive -Path $path -DestinationPath "$desti\$backup"
            Write-Host "Backup competat"
        }
    }
    else{
        Write-Host "Error $desti no existeix"
        exit 3
    }
}
else{
    "Ruta equivocada o no es un directori"
    exit 1
}