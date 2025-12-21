# Guide d'Installation - Profiles TDAH VS Code

## Architecture

**Default Profile** = Base TDAH universelle (ADHD-optimized environment)  
↓ Hérite à ↓  
**4 Profiles Spécialisés** : DevOps, CSharp-Cake, PowerShell-Core, SQL-Server-Oracle

---

## Table des Matières

1. [Prérequis](#prérequis)
2. [Étape 1: Migration TDAH vers Profile Default](#étape-1-migration-tdah-vers-profile-default)
3. [Étape 2: Installation Extension TDAH (VSIX)](#étape-2-installation-extension-tdah-vsix)
4. [Étape 3: Configuration Which Key et Status Bar](#étape-3-configuration-which-key-et-status-bar)
5. [Étape 4: Création Profiles Spécialisés](#étape-4-création-profiles-spécialisés)
6. [Étape 5: Test et Validation](#étape-5-test-et-validation)

---

## Prérequis

### 1. Installer Fira Code Font

Télécharger et installer **FiraCode Nerd Font** depuis : https://www.nerdfonts.com/font-downloads

Ou via PowerShell:
```powershell
# Télécharger FiraCode Nerd Font
Invoke-WebRequest -Uri "https://github.com/ryanoasis/nerd-fonts/releases/download/v3.1.1/FiraCode.zip" -OutFile "$env:TEMP\FiraCode.zip"
Expand-Archive -Path "$env:TEMP\FiraCode.zip" -DestinationPath "$env:TEMP\FiraCode" -Force
# Installer les fonts (double-clic sur les fichiers .ttf)
Start-Process "$env:TEMP\FiraCode"
```

### 2. Fermer VS Code

Fermer complètement VS Code avant de modifier les fichiers de configuration.

---

## Étape 1: Migration TDAH vers Profile Default

### 1.1 Installer les Extensions TDAH Core (11 extensions)

Exécuter dans PowerShell:

```powershell
# TDAH Core Extensions
code --install-extension n3rds-inc.pomodoro-timer-focus
code --install-extension johnpapa.vscode-peacock
code --install-extension gruntfuggly.todo-tree
code --install-extension alefragnani.bookmarks
code --install-extension alefragnani.project-manager
code --install-extension spmeesseman.vscode-taskexplorer
code --install-extension seunlanlege.action-buttons
code --install-extension hbenl.vscode-test-explorer
code --install-extension usernamehw.errorlens
code --install-extension eamodio.gitlens
code --install-extension esbenp.prettier-vscode
```

### 1.2 Installer Extensions Correction Orthographique FR+EN

```powershell
code --install-extension streetsidesoftware.code-spell-checker
code --install-extension streetsidesoftware.code-spell-checker-french
```

### 1.3 Installer Which Key pour affichage raccourcis

```powershell
code --install-extension VSpaceCode.whichkey
```

### 1.4 Copier Settings TDAH vers Default Profile

Ouvrir le fichier `%APPDATA%\Code\User\settings.json` et **fusionner** le contenu avec les settings de `profiles-source/TDAH.code-profile` (section `settings`).

⚠️ **Important**: Ajouter ces settings supplémentaires:

```json
{
  "locale": "en",
  "cSpell.language": "en,fr",
  "cSpell.userWords": [
    // Base VS Code
    "vscode", "keybinding", "intellisense", "markdown",
    // DevOps
    "kubectl", "helm", "namespace", "deployment", "groovy", "jenkinsfile", "dockerfile", "yaml",
    // CSharp
    "dotnet", "nuget", "omnisharp", "csharp", "linq", "async", "await",
    // PowerShell
    "pester", "cmdlet", "param", "pwsh", "runspace",
    // SQL
    "sqlserver", "oracle", "varchar", "datetime", "mssql", "tablespace", "plsql"
  ]
}
```

### 1.5 Copier Keybindings TDAH vers Default Profile

Ouvrir le fichier `%APPDATA%\Code\User\keybindings.json` et **ajouter** le contenu de `profiles-source/config/keybindings-common.json`.

---

## Étape 2: Installation Extension TDAH (VSIX)

### 2.1 Packager l'Extension

Dans PowerShell, naviguer vers le dossier `tdah-extension`:

```powershell
cd "C:\WORK\Personal\Profiles\tdah-extension"
vsce package
```

Cela créera le fichier `tdah-theme-minimal-1.2.0.vsix`.

### 2.2 Installer le VSIX

```powershell
code --install-extension tdah-theme-minimal-1.2.0.vsix
```

### 2.3 Activer le Thème TDAH

1. Ouvrir VS Code
2. Appuyer sur `Alt+T` ou `Ctrl+K Ctrl+T`
3. Sélectionner **"TDAH Minimal - Gris/Bleu Pastel"**

---

## Étape 3: Configuration Which Key et Status Bar

Ces configurations sont déjà incluses dans le fichier de settings mis à jour à l'étape 1.4.

**Vérifier** que les sections suivantes sont présentes dans `settings.json`:

```json
{
  "whichkey.delay": 750,
  "whichkey.bindings": {
    // Configuration automatique générée
  },
  "actionButtons": {
    "defaultColor": "#89CFF0",
    "reloadButton": null,
    "commands": [
      {
        "name": "📋 Shortcuts",
        "color": "#89CFF0",
        "singleInstance": true,
        "command": "markdown.showPreview",
        "args": {
          "uri": "c:/WORK/Personal/Profiles/docs/SHORTCUTS-CHEATSHEET.md"
        },
        "alignment": "right",
        "priority": 3
      },
      {
        "name": "🎯 Focus",
        "color": "#FFD700",
        "singleInstance": true,
        "command": "workbench.action.toggleZenMode",
        "alignment": "right",
        "priority": 2
      },
      {
        "name": "👤 Profile",
        "color": "#89CFF0",
        "singleInstance": true,
        "command": "workbench.actions.showProfileMenu",
        "alignment": "right",
        "priority": 1
      }
    ]
  }
}
```

---

## Étape 4: Création Profiles Spécialisés

### 4.1 Importer les Profiles

Dans VS Code:
1. `Ctrl+Shift+P` → "Profiles: Import Profile"
2. Sélectionner les fichiers `.code-profile`:
   - `profiles-source/DevOps.code-profile`
   - `profiles-source/CSharp-Cake.code-profile`
   - `profiles-source/PowerShell-Core.code-profile`
   - `profiles-source/SQL-Server-Oracle.code-profile`

### 4.2 Extensions par Profile

Après import, installer les extensions spécialisées:

#### DevOps (8 essentielles + 1 recommandée)
```powershell
# Essentielles
code --install-extension ms-kubernetes-tools.vscode-kubernetes-tools
code --install-extension ms-azuretools.vscode-docker
code --install-extension redhat.vscode-yaml
code --install-extension tim-koehler.helm-intellisense
code --install-extension stateful.runme
code --install-extension emilast.LogFileHighlighter
code --install-extension janjoerke.jenkins-pipeline-linter-connector
code --install-extension DontShaveTheYak.groovy-guru

# Recommandée
code --install-extension kennylong.kubernetes-yaml-formatter
```

#### CSharp-Cake (4 essentielles + 2 recommandées)
```powershell
# Essentielles
code --install-extension ms-dotnettools.csharp
code --install-extension ms-dotnettools.csdevkit
code --install-extension cake-build.cake-vscode
code --install-extension formulahendry.dotnet-test-explorer

# Recommandées
code --install-extension jmrog.vscode-nuget-package-manager
code --install-extension kreativ-software.csharpextensions
```

#### PowerShell-Core (2 essentielles + 1 recommandée)
```powershell
# Essentielles
code --install-extension ms-vscode.powershell
code --install-extension pspester.pester-test

# Recommandée
code --install-extension tylerleonhardt.vscode-inline-values-powershell
```

#### SQL-Server-Oracle (4 essentielles + 3 recommandées)
```powershell
# Essentielles
code --install-extension ms-mssql.mssql
code --install-extension ms-mssql.sql-database-projects-vscode
code --install-extension cweijan.vscode-database-client2
code --install-extension Oracle.sql-developer

# Recommandées
code --install-extension inferrinizzard.prettier-sql-vscode
code --install-extension mechatroner.rainbow-csv
code --install-extension dineug.vuerd-vscode
```

---

## Étape 5: Test et Validation

### 5.1 Tester les Raccourcis TDAH

- `Alt+F` → Mode Focus (Zen Mode)
- `Alt+T` → Sélecteur de thèmes (Minimal / Twilight Soft / Twilight Hard)
- `Ctrl+K` (attendre 750ms) → Menu Which Key

### 5.2 Tester les Boutons Status Bar

Vérifier que 3 boutons apparaissent à droite de la status bar:
- 📋 Shortcuts
- 🎯 Focus
- 👤 Profile

### 5.3 Tester le Switch entre Profiles

1. Cliquer sur l'icône Profile (coin bas gauche) ou bouton 👤
2. Sélectionner un profile spécialisé (DevOps, CSharp, PowerShell, SQL)
3. Vérifier que les extensions et keybindings spécifiques sont actifs

### 5.4 Vérifier la Correction Orthographique

Créer un fichier test:
```markdown
# Test Correction Orthographique

Texte en français avec faute: ortogrfe
English text with mistake: speling
```

Les fautes devraient être soulignées en FR et EN.

---

## Dépannage

### Extensions TDAH non chargées

Vérifier que les extensions sont installées:
```powershell
code --list-extensions | Select-String -Pattern "tdah|peacock|pomodoro|gitlens"
```

### Thèmes TDAH non disponibles

Vérifier installation du VSIX:
```powershell
code --list-extensions | Select-String -Pattern "tdah-theme"
```

Réinstaller si nécessaire:
```powershell
code --install-extension tdah-extension/tdah-theme-minimal-1.2.0.vsix --force
```

### Which Key ne s'affiche pas

Vérifier la configuration `whichkey.delay` dans settings.json (750ms).

### Boutons Status Bar manquants

Vérifier la section `actionButtons` dans settings.json et que l'extension `seunlanlege.action-buttons` est installée.

---

## Raccourcis Complets

Consultez [docs/SHORTCUTS-CHEATSHEET.md](docs/SHORTCUTS-CHEATSHEET.md) pour la liste complète des raccourcis par profile.

---

## Walkthrough Interactif

Après installation, ouvrir le Walkthrough Getting Started:
1. `Ctrl+Shift+P` → "Welcome: Open Walkthrough"
2. Sélectionner "TDAH Profile - Getting Started"

---

## Support

Pour des questions ou problèmes, consulter:
- [README.md](profiles-source/README.md) - Documentation complète
- [SHORTCUTS-CHEATSHEET.md](docs/SHORTCUTS-CHEATSHEET.md) - Aide-mémoire raccourcis
- [ADR Documentation](docs/adr/) - Décisions d'architecture
