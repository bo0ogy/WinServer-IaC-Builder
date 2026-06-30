2Write-Host "--- VERIFICATION ETAPE 3 (AD) ---" -ForegroundColor Cyan
$Dom = Get-ADDomain
if ($Dom.DNSRoot -eq "formation.local") { 
    Write-Host "Domaine OK : $($Dom.DNSRoot)" -ForegroundColor Green 
    Write-Host "Mode Forêt : $($Dom.ForestMode)" -ForegroundColor Gray
} else { 
    Write-Host "Domaine KO" -ForegroundColor Red 
}
