#AUTHOR: Xavier Murcia
#VERSION: 1.0


try{
    [int]$nota = Read-Host "Especifica la teva calificació"
}
catch{
    Write-Host "Has de ficar un número sencer"
    exit 1
}
Write-Host "-----------------------------"
if ($nota -lt 0 -or $nota -gt 10) {
    Write-Host "Valor incorrecte, ha de ser un valor entre el 0 i el 10"
    exit 2
}
elseif ( $nota -le 2){
    Write-Host "La teva nota és una D"
}
elseif ( $nota -le 4){
    Write-Host "La teva nota es una C-"
}
elseif ( $nota -le 6){
    Write-Host "La teva nota es una C+"
}
elseif ( $nota -le 8){
    Write-Host "La teva nota es una B"
}
elseif ( $nota -le 10){
    Write-Host "La teva nota es una A"
}
