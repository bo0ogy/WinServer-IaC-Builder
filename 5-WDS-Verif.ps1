# --- VERIFICATION WDS ---
Write-Host "--- VERIFICATION WDS ---" -ForegroundColor Cyan

# 1. Vérifier le rôle WDS
$WDSService = Get-WindowsFeature -Name WDS
if ($WDSService.InstallState -eq "Installed") {
    Write-Host "Rôle WDS : INSTALLÉ" -ForegroundColor Green
} else {
    Write-Host "Rôle WDS : MANQUANT" -ForegroundColor Red
}

# 2. Vérifier le service WDSServer
$Service = Get-Service -Name WDSServer -ErrorAction SilentlyContinue
if ($Service -and $Service.Status -eq "Running") {
    Write-Host "Service WDSServer : EN MARCHE" -ForegroundColor Green
} else {
    Write-Host "Service WDSServer : ARRÊTÉ OU MANQUANT" -ForegroundColor Red
}

# 3. Vérifier le dossier RemoteInstall
if (Test-Path "C:\RemoteInstall") {
    Write-Host "Dossier RemoteInstall : PRÉSENT" -ForegroundColor Green
} else {
    Write-Host "Dossier RemoteInstall : MANQUANT" -ForegroundColor Red
}

# 4. Vérifier la configuration WDS
try {
    $Config = wdsutil /Get-Server /Show:Config
    Write-Host "Configuration WDS : ACCESSIBLE" -ForegroundColor Green
} catch {
    Write-Host "Configuration WDS : ERREUR" -ForegroundColor Red
}
