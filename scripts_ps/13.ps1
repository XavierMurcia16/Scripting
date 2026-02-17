#AUTHOR: Xavier Murcia
#VERSION: 1.0
try {
$disabledUsers = Get-LocalUser | Select-Object name, fullname, enabled | Where-Object { $_.Enabled -eq $False }

$disabledUsers | Export-Csv -Path "usuaris_deshabilitats.csv" -NoTypeInformation

Write-Host "Usuaris ficats al csv existosament"

}
catch {Write-Host "Error"}