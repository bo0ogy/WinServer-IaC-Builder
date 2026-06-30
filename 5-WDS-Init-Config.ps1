# --- ETAPE 2 : INITIALISATION ET CONFIGURATION WDS ---
# À lancer APRÈS le redémarrage

$DossierStockage = "C:\RemoteInstall"

Write-Host "--- INITIALISATION WDS ---" -ForegroundColor Cyan

# 1. Initialiser le serveur (Créer le dossier C:\RemoteInstall)
Write-Host "Initialisation du dossier de stockage..." -ForegroundColor Yellow
wdsutil /Initialize-Server /Server:$env:COMPUTERNAME /RemInst:"$DossierStockage"

# 2. Démarrer le service WDS
Write-Host "Démarrage du service WDS..." -ForegroundColor Yellow
Start-Service WDSServer
Write-Host "Attente de l'initialisation du service..." -ForegroundColor Yellow
Start-Sleep -Seconds 15

# 3. Gérer la cohabitation avec DHCP
Write-Host "Configuration DHCP/WDS..." -ForegroundColor Yellow
wdsutil /Set-Server /UseDhcpPorts:No

# 4. Autoriser tout le monde
Write-Host "Autorisation des clients..." -ForegroundColor Yellow
wdsutil /Set-Server /AnswerClients:All

Write-Host "WDS est configuré et prêt !" -ForegroundColor Green
