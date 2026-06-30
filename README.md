# 🏗️ WinServer IaC Lab Builder

*An automated, modular PowerShell framework for deploying a fully configured Windows Server (AD DS, DNS, DHCP, WDS) environment using a Single Source of Truth.*

## 📖 Overview
This project is a complete **Infrastructure as Code (IaC)** toolkit designed to orchestrate the deployment of a Windows Server environment from scratch. It is built around a centralized configuration model and an idempotent-like execution flow to ensure stability and reusability.

### 🌟 Key Engineering Features
* **Zero-Friction Bootstrap:** Run a single dashboard (`Menu-Dashboard.ps1`). If it's your first time, the tool automatically launches a configuration wizard to generate your local variables.
* **The "Exec/Verif" Architecture:** To prevent cascading failures, every deployment step is paired with a verification script. The execution script applies the configuration, and the verification script validates the state (Services running, IPs set, AD responding) before moving forward.
* **Single Source of Truth (BYOC):** All environment variables are localized in an auto-generated `00-Variables.ps1` file. The core scripts contain zero hardcoded values, making the entire framework portable.
* **Security First:** The generated `00-Variables.ps1` file (which contains local passwords) is explicitly ignored via `.gitignore` to prevent credential leaks.

---

## 🚀 Quick Start

1. Clone the repository.
2. Right-click on **`Menu-Dashboard.ps1`** and select **Run with PowerShell**.
3. **First Run?** The orchestrator will detect that you need a configuration and launch the interactive setup assistant.
4. Follow the interactive menu from step `1A` through `4B` to deploy your infrastructure.

---

## 📂 Architecture & Workflow

The orchestrator manages the following sequential flow:

| Step | Component | Description |
|------|-----------|-------------|
| **0** | **Init / Variables** | Centralizes configuration (IP, Domain, DHCP ranges). |
| **1** | **Network & Identity** | Renames the server and sets static IP. *(Reboot Required)* |
| **2** | **Server Roles** | Installs AD DS, DNS, and DHCP binaries. |
| **3** | **Active Directory** | Promotes the server to a Domain Controller. *(Reboot Required)* |
| **4** | **DHCP Setup** | Authorizes DHCP in AD and configures the IP scope. |
| **5** | **WDS (Optional)** | Installs and configures Windows Deployment Services. |

### 🔄 Example: Exec vs Verif
```powershell
# Step 1: Execute
.\01-Exec-Reseau.ps1  # Sets the IP and renames the computer.

# Step 2: Verify (Idempotency check)
.\01-Verif-Reseau.ps1 # Fails if the IP didn't bind or the name didn't stick.
```

---

## 🛠️ Future Roadmap
- Refactor to leverage **PowerShell Desired State Configuration (DSC)** for native idempotency.
- Add fully automated, unattended execution (skipping the interactive menu).
- Export deployment results and verification logs to a structured JSON file.
