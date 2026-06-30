<#
.SYNOPSIS
    Tableau de bord centralisé pour le déploiement du Lab Infrastructure.

.DESCRIPTION
    Ce script sert de menu interactif permettant d'orchestrer l'ensemble du
    déploiement. Au lieu de lancer chaque script individuellement, l'utilisateur
    dispose d'une interface unifiée pour configurer, exécuter et vérifier
    chaque étape (Réseau, Rôles, AD, DHCP).
#>

$scriptDirectory = Split-Path -Parent $MyInvocation.MyCommand.Definition
# Si exécuté depuis la console sans chemin
if ([string]::IsNullOrEmpty($scriptDirectory)) { $scriptDirectory = "." }

function Show-Menu {
    Clear-Host
    Write-Host "==================================================================" -ForegroundColor Cyan
    Write-Host "         Tableau de Bord : Orchestrateur Infrastructure Lab       " -ForegroundColor White -BackgroundColor DarkBlue
    Write-Host "==================================================================" -ForegroundColor Cyan
    Write-Host "  Ce menu centralise l'exécution et la vérification des scripts."
    Write-Host "  Respectez l'ordre numérique pour éviter les erreurs de dépendances."
    Write-Host "==================================================================`n" -ForegroundColor Cyan
    
    Write-Host "--- ⚙️  ÉTAPE 0 : Configuration ---" -ForegroundColor Yellow
    Write-Host "  0.  Générer le fichier de Variables (00-Init-Config)"
    
    Write-Host "`n--- 🌐 ÉTAPE 1 : Identité & Réseau ---" -ForegroundColor Yellow
    Write-Host "  1A. Configurer le Réseau et Renommer     [EXEC]  (Reboot requis)"
    Write-Host "  1B. Vérifier la configuration Réseau     [VERIF]"
    
    Write-Host "`n--- 📦 ÉTAPE 2 : Installation des Rôles ---" -ForegroundColor Yellow
    Write-Host "  2A. Installer AD DS, DNS et DHCP         [EXEC]"
    Write-Host "  2B. Vérifier l'installation des Rôles    [VERIF]"
    
    Write-Host "`n--- 👑 ÉTAPE 3 : Promotion Active Directory ---" -ForegroundColor Yellow
    Write-Host "  3A. Promouvoir en Contrôleur de Domaine  [EXEC]  (Reboot requis)"
    Write-Host "  3B. Vérifier la promotion AD             [VERIF]"
    
    Write-Host "`n--- 📡 ÉTAPE 4 : Configuration DHCP ---" -ForegroundColor Yellow
    Write-Host "  4A. Configurer et autoriser le DHCP      [EXEC]"
    Write-Host "  4B. Vérifier le fonctionnement du DHCP   [VERIF]"
    
    Write-Host "`n--- 🚪 OPTIONS ---" -ForegroundColor Yellow
    Write-Host "  Q.  Quitter"
    Write-Host "==================================================================" -ForegroundColor Cyan
}

function Invoke-LabScript {
    param([string]$ScriptName)
    $scriptPath = Join-Path $scriptDirectory $ScriptName
    if (Test-Path $scriptPath) {
        Write-Host "`n>>> Lancement de : $ScriptName" -ForegroundColor Magenta
        Write-Host "---------------------------------------------------" -ForegroundColor DarkGray
        try {
            & $scriptPath
        } catch {
            Write-Host "`n[ERREUR] Une erreur s'est produite lors de l'exécution : $_" -ForegroundColor Red
        }
        Write-Host "---------------------------------------------------" -ForegroundColor DarkGray
    } else {
        Write-Host "`n[ERREUR] Le fichier $scriptPath est introuvable." -ForegroundColor Red
    }
    Write-Host "`nAppuyez sur une touche pour retourner au menu principal..." -ForegroundColor DarkCyan
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
}

# --- Initialisation Automatique ---
$variablesPath = Join-Path $scriptDirectory "00-Variables.ps1"
if (-not (Test-Path $variablesPath)) {
    Clear-Host
    Write-Host "⚠️ Fichier de configuration (00-Variables.ps1) introuvable." -ForegroundColor Yellow
    Write-Host "Lancement de l'assistant de configuration initiale...`n" -ForegroundColor Cyan
    Start-Sleep -Seconds 2
    
    $initPath = Join-Path $scriptDirectory "00-Init-Config.ps1"
    if (Test-Path $initPath) {
        & $initPath
        Write-Host "`nAppuyez sur une touche pour accéder au tableau de bord..." -ForegroundColor DarkCyan
        $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
    }
}

# --- Boucle Principale du Menu ---
while ($true) {
    Show-Menu
    $choice = Read-Host "`n👉 Sélectionnez une action (ex: 1A, 2B, Q)"
    
    switch ($choice.ToLower().Trim()) {
        '0'  { Invoke-LabScript "00-Init-Config.ps1" }
        
        '1a' { Invoke-LabScript "01-Exec-Reseau.ps1" }
        '1b' { Invoke-LabScript "01-Verif-Reseau.ps1" }
        
        '2a' { Invoke-LabScript "02-Exec-Roles.ps1" }
        '2b' { Invoke-LabScript "02-Verif-Roles.ps1" }
        
        '3a' { Invoke-LabScript "03-Exec-Promo.ps1" }
        '3b' { Invoke-LabScript "03-Verif-Promo.ps1" }
        
        '4a' { Invoke-LabScript "04-Exec-DHCP.ps1" }
        '4b' { Invoke-LabScript "04-Verif-DHCP.ps1" }
        
        'q'  { 
            Write-Host "`nFermeture de l'orchestrateur. À bientôt !`n" -ForegroundColor Green
            break 
        }
        default {
            Write-Host "`n⚠️ Option invalide. Veuillez entrer un choix valide (ex: 1a)." -ForegroundColor Red
            Start-Sleep -Seconds 2
        }
    }
}
