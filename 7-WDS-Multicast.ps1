# --- CONFIGURATION RADIO MULTICAST ---
# On récupère le nom exact de l'image qu'on vient d'installer
$Image = Get-WdsInstallImage | Select-Object -First 1
$NomImage = $Image.ImageName
$Groupe   = $Image.ImageGroup
$RadioName = "Diffusion_Lab"

Write-Host "Configuration du Multicast pour : $NomImage" -ForegroundColor Yellow

# Création de la diffusion
# Le serveur attendra 2 Clients avant de lancer l'installation
New-WdsMulticastTransmission -ImageName $NomImage `
                             -ImageGroup $Groupe `
                             -TransmissionName $RadioName `
                             -FriendlyName "Install Groupée (Attente 2 VMs)" `
                             -ClientCount 2 

Write-Host "RADIO ACTIVE ! En attente de 2 auditeurs..." -ForegroundColor Green
