Write-Host "--- VERIFICATION ETAPE 4 (DHCP) ---" -ForegroundColor Cyan
$Scope = Get-DhcpServerv4Scope -ScopeId "192.168.1.0"
if ($Scope.State -eq "Active") {
    Write-Host "Scope DHCP : ACTIF" -ForegroundColor Green
    Get-DhcpServerv4OptionValue -ScopeId "192.168.1.0" | Select OptionId, Value | Format-Table
} else {
    Write-Host "Scope DHCP : INACTIF" -ForegroundColor Red
}
