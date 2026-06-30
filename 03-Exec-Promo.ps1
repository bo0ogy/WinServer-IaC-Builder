# --- COLLER LE BLOC VARIABLES ICI ---
$DomainName = "formation.local"; $NetBIOS = "FORMATION"; $SafeModePass = ConvertTo-SecureString "P@ssw0rd123!" -AsPlainText -Force

# Promotion DC
Install-ADDSForest -DomainName $DomainName `
    -DomainNetbiosName $NetBIOS `
    -InstallDns:$true `
    -SafeModeAdministratorPassword $SafeModePass `
    -Force:$true
