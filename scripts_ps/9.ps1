#AUTHOR: Xavier Murcia
#VERSION: 10000.0 (m'he estat més d'una hora)

#fiquem els directoris de users dintre d'una variable
$directoris = (Get-ChildItem -PATH C:\Users -Directory)
#linea en blanco por presentación:
Write-Host ""
for ($i = 0; $i -lt $directoris.Count; $i++) {
    #Busquem en els directoris (fullname per que doni la ruta sencera) fitxers de manera recursiva, i l'enviem al Measure
    $mesured = (Get-ChildItem -Path $directoris[$i].FullName -File -Recurse | Measure-Object -Property Length -Sum)
    #Tornem el resultat de Bytes a KB
    $mb = [math]::Round($mesured.sum / 1MB, 2)
    Write-Host "$($directoris[$i].Name) = $($mb)MB"
}