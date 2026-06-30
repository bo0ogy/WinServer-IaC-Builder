# --- COLLER LE BLOC VARIABLES ICI ---
$ServerName = "AD1"; $IPAddress = "192.168.1.90"; $Prefix = 24; $DNS = "127.0.0.1"

# 1. Configuration Réseau
$Adapter = Get-NetAdapter | Where-Object Status -eq "Up" | Select-Object -First 1
Rename-NetAdapter -Name $Adapter.Name -NewName "LAN_Lab"
New-NetIPAddress -InterfaceAlias "LAN_Lab" -IPAddress $IPAddress -PrefixLength $Prefix -Force
Set-DnsClientServerAddress -InterfaceAlias "LAN_Lab" -ServerAddresses $DNS

# 2. Renommage Serveur et Reboot
Rename-Computer -NewName $ServerName -Force
Write-Host "Redémarrage dans 5 secondes..." -ForegroundColor Red
Start-Sleep -Seconds 5
Restart-Computer
