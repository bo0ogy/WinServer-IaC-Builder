# --- COLLER LE BLOC VARIABLES ICI ---
$ServerName = "AD1"; $DomainName = "formation.local"; $IPAddress = "192.168.1.90"; $Gateway = "192.168.1.254"
$ScopeName = "Plage_Lab"; $ScopeID = "192.168.1.0"; $Start = "192.168.1.100"; $End = "192.168.1.200"

# 1. Autorisation & Scope
Add-DhcpServerInDC -DnsName "$ServerName.$DomainName" -IPAddress $IPAddress
Add-DhcpServerv4Scope -Name $ScopeName -StartRange $Start -EndRange $End -SubnetMask "255.255.255.0" -State Active

# 2. Options de base
Set-DhcpServerv4OptionValue -ScopeId $ScopeID -Router $Gateway -DnsServer $IPAddress -DnsDomain $DomainName

# 3. Options PXE / WDS (Optionnel si tu ne fais pas de WDS tout de suite, mais utile pour le Lab complet)
Set-DhcpServerv4OptionValue -ScopeId $ScopeID -OptionId 66 -Value "$ServerName.$DomainName"
Set-DhcpServerv4OptionValue -ScopeId $ScopeID -OptionId 67 -Value "boot\x64\wdsmgfw.efi"
