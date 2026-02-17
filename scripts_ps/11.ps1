#AUTHOR: Xavier Murcia
#VERSION: 2.1

try {
    
    $resultados = Get-LocalUser | Select-Object Name, Enabled, @{
        Name       = "LastLogon"
        Expression = { 
            if ($_.LastLogon) { 
                $_.LastLogon.ToString("yyyy-MM-dd HH:mm:ss") 
            } else {"null"}}}
             
        $resultados | ConvertTo-Json | Out-File "usuaris_locals.json" 
        Write-Host "Fitxer JSON generat correctament"
}
catch {
    Write-Host "Error"
    exit 1
}