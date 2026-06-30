$IPAddress = "192.168.1.90"; $ServerName = "AD1"

Write-Host "--- VERIFICATION ETAPE 1 ---" -ForegroundColor Cyan
# Vérif IP
$CheckIP = Get-NetIPConfiguration | Where-Object { $_.IPv4Address.IPAddress -eq $IPAddress }
if ($CheckIP) { Write-Host "IP ($IPAddress) : OK" -ForegroundColor Green } else { Write-Host "IP : ERREUR" -ForegroundColor Red }

# Vérif Nom
if ($env:COMPUTERNAME -eq $ServerName) { Write-Host "Nom ($ServerName) : OK" -ForegroundColor Green } else { Write-Host "Nom : ERREUR ($env:COMPUTERNAME)" -ForegroundColor Red }
