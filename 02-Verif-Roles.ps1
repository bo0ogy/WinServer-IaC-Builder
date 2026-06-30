Write-Host "--- VERIFICATION ETAPE 2 ---" -ForegroundColor Cyan
$Roles = @("AD-Domain-Services", "DNS", "DHCP")
foreach ($Role in $Roles) {
    if ((Get-WindowsFeature $Role).InstallState -eq "Installed") {
        Write-Host "$Role : INSTALLÉ" -ForegroundColor Green
    } else {
        Write-Host "$Role : MANQUANT" -ForegroundColor Red
    }
}
