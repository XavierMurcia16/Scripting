#AUTHOR: Xavier Murcia
#VERSION: 1.1

#fiquem els directoris de users dintre d'una variable
$readed = Read-Host "Indica els directoris a mesurar (separats per comas)"
#separem les rutes amb les comes
$splited = ($readed.Split(","))
#linia en blanc per presentació:
Write-Host ""
for ($i = 0; $i -lt $splited.Count; $i++) {
    #eliminem espais i cometes
    $rutaLimpia = $splited[$i].Trim().Replace('"','').Replace("'", "")
    if (Test-Path $rutaLimpia) {
        $directorioObj = Get-Item $rutaLimpia
        # #Busquem en els directoris (fullname per que doni la ruta sencera) fitxers de manera recursiva, i l'enviem al Measure
        $mesured = Get-ChildItem -Path $directorioObj.FullName -File -Recurse -ErrorAction SilentlyContinue | Measure-Object -Property Length -Sum
        # Classificar en MB o KB
        if ($mesured.Sum -gt 1MB) {
            $mb = [int]($mesured.Sum / 1MB)
            Write-Host "$($directorioObj.Name) = $mb MB"
        } else {
            $kb = [int]($mesured.Sum / 1KB)
            Write-Host "$($directorioObj.Name) = $kb KB"
        }
    } 
    else {
        Write-Host "ERROR: No trobo la ruta: [$rutaLimpia]"
    }
}