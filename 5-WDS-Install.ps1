# --- CONFIGURATION DU RESTAURANT (WDS) ---
$DossierStockage = "C:\RemoteInstall"

# 1. Installer le rôle WDS
Write-Host "Installation du service WDS..." -ForegroundColor Yellow
Install-WindowsFeature -Name WDS -IncludeManagementTools

# 2. Initialiser le serveur (Créer le dossier C:\RemoteInstall)
Write-Host "Initialisation du dossier de stockage..." -ForegroundColor Yellow
wdsutil /Initialize-Server /Server:$env:COMPUTERNAME /RemInst:$DossierStockage

# 3. Gérer la cohabitation avec DHCP (CRITIQUE pour ton segment)
# On dit à WDS : "Ne réponds pas sur le port 67, laisse le DHCP faire, mais ajoute l'option 60"
wdsutil /Set-Server /UseDhcpPorts:No /DhcpsOption60:Yes

# 4. Autoriser tout le monde (C'est un Lab, on est gentil)
Set-WdsServer -AnswerClients All

# 5. Démarrer le service
Start-Service WDSServer
Write-Host "WDS est installé et en écoute !" -ForegroundColor Green
