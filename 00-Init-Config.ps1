<#
.SYNOPSIS
    Script interactif pour générer le fichier de configuration 00-Variables.ps1.

.DESCRIPTION
    Ce script pose une série de questions à l'utilisateur pour configurer
    les paramètres du laboratoire (Réseau, AD, DHCP). Il fournit des explications
    pour chaque paramètre et propose des valeurs par défaut.
    Il génère ensuite le fichier 00-Variables.ps1 utilisé par les autres scripts.
#>

Write-Host "=========================================================" -ForegroundColor Cyan
Write-Host "      Assistant de Configuration du Lab Infrastructure   " -ForegroundColor Cyan
Write-Host "=========================================================" -ForegroundColor Cyan
Write-Host "Cet assistant va générer le fichier '00-Variables.ps1'."
Write-Host "Appuyez sur 'Entrée' sans rien écrire pour utiliser la valeur par défaut [entre crochets]."
Write-Host "=========================================================" -ForegroundColor Cyan
Write-Host ""

function Read-Prompt {
    param (
        [string]$Description,
        [string]$PromptText,
        [string]$DefaultValue
    )
    Write-Host "- $Description" -ForegroundColor Yellow
    $result = Read-Host "  $PromptText [$DefaultValue]"
    if ([string]::IsNullOrWhiteSpace($result)) {
        return $DefaultValue
    }
    return $result
}

# --- Identité du Serveur ---
Write-Host "`n[1/3] Identité du Serveur et Domaine" -ForegroundColor Green
$ServerName = Read-Prompt -Description "Le nom de la machine (Hostname)." -PromptText "Nom du serveur" -DefaultValue "AD1"
$DomainName = Read-Prompt -Description "Le nom de domaine complet (FQDN) pour l'Active Directory." -PromptText "Nom de domaine" -DefaultValue "formation.local"
$NetBIOS    = Read-Prompt -Description "Le nom court du domaine (généralement la première partie du FQDN en majuscules)." -PromptText "Nom NetBIOS" -DefaultValue "FORMATION"

# --- Configuration Réseau ---
Write-Host "`n[2/3] Configuration Réseau" -ForegroundColor Green
$IPAddress  = Read-Prompt -Description "L'adresse IP statique qui sera attribuée au serveur." -PromptText "Adresse IP" -DefaultValue "192.168.1.90"
$Prefix     = Read-Prompt -Description "Le masque de sous-réseau au format CIDR (ex: 24 pour 255.255.255.0)." -PromptText "Préfixe (CIDR)" -DefaultValue "24"
$Gateway    = Read-Prompt -Description "L'adresse de la passerelle par défaut (Routeur)." -PromptText "Passerelle" -DefaultValue "192.168.1.254"
$DNS        = Read-Prompt -Description "L'adresse du serveur DNS. Sur un Contrôleur de Domaine, on utilise souvent la boucle locale." -PromptText "Serveur DNS" -DefaultValue "127.0.0.1"

# --- Configuration DHCP ---
Write-Host "`n[3/3] Configuration DHCP" -ForegroundColor Green
$ScopeName  = Read-Prompt -Description "Le nom d'affichage de la plage DHCP." -PromptText "Nom de l'étendue" -DefaultValue "Plage_Client_Lab"
$ScopeID    = Read-Prompt -Description "L'identifiant réseau de l'étendue DHCP (généralement l'IP réseau)." -PromptText "ID de l'étendue (Réseau)" -DefaultValue "192.168.1.0"
$StartRange = Read-Prompt -Description "La première adresse IP distribuée par le DHCP." -PromptText "IP de début" -DefaultValue "192.168.1.100"
$EndRange   = Read-Prompt -Description "La dernière adresse IP distribuée par le DHCP." -PromptText "IP de fin" -DefaultValue "192.168.1.200"

# --- Mot de passe ---
Write-Host "`n[Sécurité] Mot de passe DSRM" -ForegroundColor Green
Write-Host "- Le mot de passe du mode de restauration des services d'annuaire (DSRM)." -ForegroundColor Yellow
$SafeModePass = Read-Host "  Mot de passe [P@ssw0rd123!]"
if ([string]::IsNullOrWhiteSpace($SafeModePass)) {
    $SafeModePass = "P@ssw0rd123!"
}

# --- Génération du fichier ---
$scriptDirectory = Split-Path -Parent $MyInvocation.MyCommand.Definition
$filePath = Join-Path -Path $scriptDirectory -ChildPath "00-Variables.ps1"

# Si exécuté en sélection/console, MyCommand.Definition peut être vide
if ([string]::IsNullOrEmpty($scriptDirectory)) {
    $filePath = ".\00-Variables.ps1"
}

$fileContent = @"
# --- CONFIGURATION GLOBALE $($ServerName) ---
`$ServerName = "$ServerName"
`$DomainName = "$DomainName"
`$NetBIOS    = "$NetBIOS"
`$IPAddress  = "$IPAddress"
`$Prefix     = $Prefix
`$Gateway    = "$Gateway"
`$DNS        = "$DNS"
`$ScopeName  = "$ScopeName"
`$ScopeID    = "$ScopeID"
`$StartRange = "$StartRange"
`$EndRange   = "$EndRange"
`$SafeModePass = ConvertTo-SecureString "$SafeModePass" -AsPlainText -Force
"@

$fileContent | Out-File -FilePath $filePath -Encoding UTF8 -Force

Write-Host "`n=========================================================" -ForegroundColor Cyan
Write-Host "Succès : Configuration sauvegardée dans $filePath" -ForegroundColor Green
Write-Host "Le laboratoire est prêt pour le déploiement." -ForegroundColor Green
Write-Host "=========================================================" -ForegroundColor Cyan
