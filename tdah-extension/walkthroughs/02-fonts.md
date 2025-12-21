# Installation Fira Code

La police **FiraCode Nerd Font** est essentielle pour la différenciation humain/machine (ADR-0002).

## Pourquoi Fira Code ?

- **Ligatures** : Rend le code plus lisible (`=>`, `!=`, `<=`)
- **Espacement optimal** : Réduit la fatigue visuelle
- **Différenciation** : 
  - Éditeur (code écrit par vous) = Fira Code
  - Terminal/Debug/Chat (sorties machine) = Courier New

## Installation

### Windows (PowerShell)

```powershell
# Télécharger
Invoke-WebRequest -Uri "https://github.com/ryanoasis/nerd-fonts/releases/download/v3.1.1/FiraCode.zip" -OutFile "$env:TEMP\FiraCode.zip"

# Extraire
Expand-Archive -Path "$env:TEMP\FiraCode.zip" -DestinationPath "$env:TEMP\FiraCode" -Force

# Ouvrir le dossier pour installer les fonts
Start-Process "$env:TEMP\FiraCode"
```

Double-cliquez sur les fichiers `.ttf` pour installer.

### Alternative

Téléchargez depuis : [NerdFonts.com](https://www.nerdfonts.com/font-downloads)

---

_Une fois installée, VS Code utilisera automatiquement Fira Code dans l'éditeur._
