#AUTHOR: Xavier Murcia
#VERSION: 1.3


try{
    [int]$nota = Read-Host "Especifica la teva calificació"
}
catch{
    Write-Host "Has de ficar un número sencer"
    exit 1
}
Write-Host "-----------------------------"

Switch ($nota) {
    { $_ -ge 0 -and $_ -le 2 } {Write-Host "La teva nota es una D"}
    { $_ -gt 2 -and $_ -le 4 } {Write-Host "La teva nota es una C-"}
    { $_ -gt 4 -and $_ -le 6 } {Write-Host "La teva nota es una C+"}
    { $_ -gt 6 -and $_ -le 8 } {Write-Host "La teva nota es una B"}
    { $_ -gt 8 -and $_ -le 10 } {Write-Host "La teva nota es una A"}
    Default {Write-Host "Valor incorrecte, ha de ser un valor entre el 0 i el 10"}
}