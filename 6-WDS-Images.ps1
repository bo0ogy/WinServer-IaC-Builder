# --- IMPORTATION DES IMAGES ---
$LettreDVD = "D:"  # <--- VÉRIFIE QUE C'EST BIEN D: (Sinon change la lettre ici)
$NomGroupe = "Serveurs_2019"

# Chemins des fichiers WIM sur le DVD
$BootWim    = "$LettreDVD\sources\boot.wim"
$InstallWim = "$LettreDVD\sources\install.wim"

# 1. Vérification de sécurité
if (-not (Test-Path $InstallWim)) {
    Write-Host "ERREUR : Je ne trouve pas le DVD Windows en $LettreDVD !" -ForegroundColor Red
    Break
}

# 2. Importer l'image de BOOT (Le menu de démarrage bleu)
Write-Host "Copie de l'image de BOOT (Patience...)" -ForegroundColor Cyan
Import-WdsBootImage -Path $BootWim -NewImageName "Boot Setup Server" -SkipVerify

# 3. Importer l'image d'INSTALLATION (Le système complet)
Write-Host "Création du groupe d'images..." -ForegroundColor Cyan
New-WdsInstallImageGroup -Name $NomGroupe

Write-Host "Copie de l'image d'INSTALLATION (C'est le plus long...)" -ForegroundColor Cyan
Import-WdsInstallImage -Path $InstallWim -ImageGroup $NomGroupe -SkipVerify

Write-Host "SUCCÈS ! Les images sont chargées." -ForegroundColor Green
