#AUTHOR: Xavier Murcia
#VERSION: 1.1

$csv = $args[0]
if (-not (Test-Path $csv -PathType Leaf)){
    Write-Host "El fitxer no existeix o la ruta es incorrecte"
    exit 1
}
$dades = Import-Csv $csv

foreach ($fila in $dades){
    #Identificadors de dins del csv:
    $nom = $fila.usuari
    $path = $fila.directori
    #Verificacions si existeixen els usuaris y carpetes:
    $verifyUser = Get-LocalUser -Name $nom -ErrorAction SilentlyContinue
    $verifyPath = Test-Path -PathType Container $path -ErrorAction SilentlyContinue
    #Creació contrasenyes "segures"
    $passwordUser = "$nom-1234" | ConvertTo-SecureString -AsPlainText -Force
    if ($verifyUser){
        #L'usuari ja existeix
        Write-Host "l'usuari $nom ja existeix"
        Write-Host ""
    }
    else {
        #L'usuari no existeix
        New-LocalUser $nom -Password $passwordUser | Out-Null
        Write-Host "Usuari $nom creat exitosament"
        Write-Host ""
    }
    if ($verifyPath){
        Write-Host "el directori $path ja existeix"
        Write-Host ""
    }
    else {
        New-Item -Path $path -ItemType Directory | Out-Null
        Write-Host "directori $path creat exitosament"
        Write-Host ""
    }
}
