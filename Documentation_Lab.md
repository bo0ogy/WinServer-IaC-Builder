# Guide de Déploiement : Infrastructure Lab AD1

Ce document décrit la logique de fonctionnement et l'ordre d'exécution des scripts PowerShell utilisés pour mettre en place l'environnement de laboratoire Windows Server.

## 🏗️ Logique de Conception

L'automatisation repose sur un modèle **"Exec-Verif"** (Exécution puis Vérification) :

1.  **Scripts Exec (XX-Exec-...)** : Réalisent les actions de configuration.
2.  **Scripts Verif (XX-Verif-...)** : Contrôlent que l'état attendu est atteint avant de passer à l'étape suivante.

---

## 🚀 Ordre d'Exécution

Le déploiement DOIT être effectué dans l'ordre numérique pour respecter les dépendances techniques (le réseau avant le domaine, le domaine avant le DHCP, etc.).

### Étape 0 : Définition des Variables

**Fichier** : `00-Variables.ps1`

- **Rôle** : Centralise toute la configuration (Noms, IPs, Domaines, Mots de passe).
- **Logique** : Ce fichier sert de référence unique ("Single Source of Truth") pour tous les autres scripts.

### Étape 1 : Identité et Réseau (Reboot requis)

**Fichiers** : `01-Exec-Reseau.ps1` -> `01-Verif-Reseau.ps1`

- **Action** :
  - Renomme l'adaptateur réseau et configure l'IP statique.
  - Renomme le serveur en `AD1`.
- **Logique** : Le serveur doit avoir une identité fixe et une IP stable avant d'être promu Contrôleur de Domaine.
- **Note** : Le serveur redémarre automatiquement à la fin du script Exec.

### Étape 2 : Installation des Rôles

**Fichiers** : `02-Exec-Roles.ps1` -> `02-Verif-Roles.ps1`

- **Action** : Installe les briques logicielles nécessaires : AD DS, DNS et DHCP.
- **Logique** : On installe les binaires (Features) avant de les configurer.

### Étape 3 : Promotion du Domaine (Reboot requis)

**Fichiers** : `03-Exec-Promo.ps1` -> `03-Verif-Promo.ps1`

- **Action** : Crée la nouvelle forêt Active Directory `formation.local`.
- **Logique** : Transforme le serveur autonome en Contrôleur de Domaine (DC).
- **Note** : Un redémarrage important a lieu après cette étape.

### Étape 4 : Configuration DHCP

**Fichiers** : `04-Exec-DHCP.ps1` -> `04-Verif-DHCP.ps1`

- **Action** :
  - Autorise le serveur DHCP dans l'AD.
  - Crée l'étendue (Scope) pour les clients.
  - Configure les options (Gateway, DNS, PXE).
- **Logique** : Le service DHCP dépend de l'Active Directory pour son autorisation.

### Étape 5+ : Services de Déploiement (WDS)

**Localisation** : Dossier `LAB\`
**Fichiers** : `5-WDS-Install.ps1`, `6-WDS-Images.ps1`, `7-WDS-Multicast.ps1`

- **Action** : Installe et configure le serveur de déploiement d'images.
- **Logique** : Permet l'installation automatique d'autres machines via le réseau une fois que l'infrastructure de base (AD/DNS/DHCP) est opérationnelle.

---

## 🛠️ Utilisation recommandée

1. Ouvrir `00-Variables.ps1` et ajuster les valeurs si nécessaire.
2. Exécuter les scripts un par un en respectant la numérotation.
3. Toujours lancer le script de **Verif** correspondant après un script **Exec** pour valider l'étape.
