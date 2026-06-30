# --- ETAPE 1 : INSTALLATION WDS UNIQUEMENT ---
# Ce script installe juste le rôle WDS et redémarre

Write-Host "Installation du rôle WDS..." -ForegroundColor Yellow
Install-WindowsFeature -Name WDS -IncludeManagementTools -Restart

Write-Host "Redémarrage automatique dans 5 secondes..." -ForegroundColor Red
Start-Sleep -Seconds 5
Restart-Computer
