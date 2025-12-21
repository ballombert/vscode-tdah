# Profiles VS Code TDAH - Documentation Complète

## 📋 Table des Matières

- [Vue d'Ensemble](#vue-densemble)
- [Architecture](#architecture)
- [Prérequis](#prérequis)
- [Installation](#installation)
- [Profiles Disponibles](#profiles-disponibles)
- [Raccourcis Clavier](#raccourcis-clavier)
- [Extensions](#extensions)
- [Configuration Which Key](#configuration-which-key)
- [Boutons Status Bar](#boutons-status-bar)
- [Thèmes TDAH](#thèmes-tdah)
- [Correction Orthographique](#correction-orthographique)
- [ADR - Décisions d'Architecture](#adr---décisions-darchitecture)
- [Support et Dépannage](#support-et-dépannage)

---

## Vue d'Ensemble

Les **Profiles TDAH** sont un ensemble de configurations VS Code optimisées pour les développeurs avec ADHD/ASD. L'objectif est de **réduire la charge cognitive**, **améliorer la concentration**, et **optimiser le flux de travail**.

### Principes TDAH

- **Interface épurée** : Activity bar en haut, menu compact, limites d'onglets (6 max)
- **Différenciation visuelle** : Fonts différenciées pour code (humain) vs terminal (machine)
- **Feedback immédiat** : Erreurs inline, tests visuels, annotations Git
- **Gestion hyperfocus** : Pomodoro timer, mode Zen, thèmes adaptatifs
- **Ancres cognitives** : Bookmarks, Todo Tree, Project Manager

### Version

**1.2.0** - Décembre 2025

---

## Architecture

### Héritage de Profiles

```
Default Profile (TDAH Base)
│
├── 180+ settings TDAH-optimized
├── 11 extensions TDAH Core
├── 18 keybindings communs (Git, Navigation, Focus)
├── 3 thèmes (Minimal, Twilight Soft, Twilight Hard)
├── Which Key (menu raccourcis hiérarchique)
├── Correction orthographique FR+EN
└── Boutons status bar (📋 Shortcuts, 🎯 Focus, 👤 Profile)
    │
    ↓ Hérite à ↓
    │
    ├── DevOps $(cloud)
    │   ├── 8 extensions Kubernetes/Helm/Jenkins
    │   ├── 8 keybindings DevOps
    │   └── Settings YAML/Groovy/Logs
    │
    ├── CSharp-Cake $(symbol-method)
    │   ├── 4 extensions .NET/C#
    │   ├── 5 keybindings Build/Run/Test/Debug
    │   └── Settings OmniSharp/Roslyn
    │
    ├── PowerShell-Core $(terminal-powershell)
    │   ├── 2 extensions PowerShell/Pester
    │   ├── 3 keybindings Execute/Test/Panel
    │   └── Settings OTBS/ScriptAnalysis
    │
    └── SQL-Server-Oracle $(database)
        ├── 4 extensions SQL Server/Oracle
        ├── 4 keybindings Execute/Switch DB/Clear
        └── Settings Query History/Formatters
```

### Réduction de Duplication

**Avant** : Chaque profile dupliquait 180+ settings  
**Après** : 85% de réduction grâce à l'héritage (ADR-0006)

---

## Prérequis

### 1. VS Code Version

- **Minimum** : 1.90.0
- **Recommandé** : 1.107+ (support Codicons icons)

### 2. Fira Code Font

Télécharger et installer **FiraCode Nerd Font** :

- [NerdFonts.com - FiraCode](https://www.nerdfonts.com/font-downloads)

Ou via PowerShell :

```powershell
Invoke-WebRequest -Uri "https://github.com/ryanoasis/nerd-fonts/releases/download/v3.1.1/FiraCode.zip" -OutFile "$env:TEMP\FiraCode.zip"
Expand-Archive -Path "$env:TEMP\FiraCode.zip" -DestinationPath "$env:TEMP\FiraCode" -Force
Start-Process "$env:TEMP\FiraCode"  # Installer les .ttf
```

### 3. Node.js & VSCE (Pour packager l'extension TDAH)

```powershell
# Installer vsce globalement
npm install -g @vscode/vsce
```

---

## Installation

### Méthode Complète (Recommandée)

Suivez le [Guide d'Installation Complet](../INSTALLATION-GUIDE.md) step-by-step.

### Résumé Rapide

#### Étape 1 : Extensions TDAH Core (11)

```powershell
# TDAH Core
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

# Which Key & Spell Check
code --install-extension VSpaceCode.whichkey
code --install-extension streetsidesoftware.code-spell-checker
code --install-extension streetsidesoftware.code-spell-checker-french
```

#### Étape 2 : Packager et Installer Extension TDAH

```powershell
cd ../tdah-extension
vsce package
code --install-extension tdah-theme-minimal-1.2.0.vsix
```

#### Étape 3 : Copier Settings & Keybindings

Copier le contenu de `TDAH.code-profile` → `%APPDATA%\Code\User\settings.json` et `config/keybindings-common.json` → `%APPDATA%\Code\User\keybindings.json`.

Ajouter les settings Which Key depuis `config/settings-whichkey-actionbuttons.json`.

#### Étape 4 : Importer Profiles Spécialisés

Dans VS Code : `Ctrl+Shift+P` → "Profiles: Import Profile" → Sélectionner `.code-profile` files.

---

## Profiles Disponibles

### 🌐 Default (TDAH Base)

**Description** : Profile universel ADHD-optimisé, base de tous les autres profiles.

**Icône** : Aucune (profile par défaut VS Code)

**Extensions** : 11 TDAH Core + Which Key + Spell Check

**Raccourcis** : 18 (Git, Navigation, Focus, Themes)

**Usage** : Activé par défaut, utilisé pour travail général ou non spécialisé.

---

### ☁️ DevOps

**Description** : Kubernetes, Helm, Docker, Jenkins, CI/CD

**Icône** : `$(cloud)`

**Extensions Essentielles (8)** :
- `ms-kubernetes-tools.vscode-kubernetes-tools`
- `ms-azuretools.vscode-docker`
- `redhat.vscode-yaml`
- `tim-koehler.helm-intellisense`
- `stateful.runme`
- `emilast.LogFileHighlighter`
- `janjoerke.jenkins-pipeline-linter-connector`
- `DontShaveTheYak.groovy-guru`

**Extensions Recommandées (1)** :
- `kennylong.kubernetes-yaml-formatter`

**Raccourcis Spécifiques** :

| Raccourci | Action | Contexte |
|-----------|--------|----------|
| `Ctrl+K A` | kubectl apply | YAML |
| `Ctrl+K V` | kubectl get | Tous fichiers |
| `Ctrl+K L` | Logs (Helm/Jenkins) | YAML/Groovy |
| `Ctrl+K D` | helm deploy | YAML |
| `Ctrl+K J` | Trigger build | Tous fichiers |
| `Ctrl+K X` | Abort build | Tous fichiers |
| `Ctrl+K S` | Build status | Tous fichiers |
| `Ctrl+K F` | Format | YAML/Groovy |

---

### 🔧 CSharp-Cake

**Description** : .NET, C#, Cake Build

**Icône** : `$(symbol-method)`

**Extensions Essentielles (4)** :
- `ms-dotnettools.csharp`
- `ms-dotnettools.csdevkit`
- `cake-build.cake-vscode`
- `formulahendry.dotnet-test-explorer`

**Extensions Recommandées (2)** :
- `jmrog.vscode-nuget-package-manager`
- `kreativ-software.csharpextensions`

**Raccourcis Spécifiques** :

| Raccourci | Action | Contexte |
|-----------|--------|----------|
| `Ctrl+K B` | Build | C# |
| `Ctrl+K R` | Run | C# |
| `Ctrl+K T` | Test | C# |
| `Ctrl+K D` | Debug | C# (si pas en debug) |
| `Ctrl+K F` | Format | C# |

---

### ⚡ PowerShell-Core

**Description** : Scripts PowerShell, Pester Tests

**Icône** : `$(terminal-powershell)`

**Extensions Essentielles (2)** :
- `ms-vscode.powershell`
- `pspester.pester-test`

**Extensions Recommandées (1)** :
- `tylerleonhardt.vscode-inline-values-powershell`

**Raccourcis Spécifiques** :

| Raccourci | Action | Contexte |
|-----------|--------|----------|
| `Ctrl+K E` | Execute script | PowerShell |
| `Ctrl+K T` | Run Pester tests | PowerShell |
| `Ctrl+K P` | Toggle panel | PowerShell |
| `Ctrl+K F` | Format | PowerShell |

---

### 🗄️ SQL-Server-Oracle

**Description** : SQL Server, Oracle, Database Management

**Icône** : `$(database)`

**Extensions Essentielles (4)** :
- `ms-mssql.mssql` (SQL Server)
- `ms-mssql.sql-database-projects-vscode`
- `cweijan.vscode-database-client2`
- `Oracle.sql-developer`

**Extensions Recommandées (3)** :
- `inferrinizzard.prettier-sql-vscode` (Formatter)
- `mechatroner.rainbow-csv` (CSV visualization)
- `dineug.vuerd-vscode` (ERD Editor)

**Raccourcis Spécifiques** :

| Raccourci | Action | Contexte |
|-----------|--------|----------|
| `Ctrl+K E` | Execute query | SQL |
| `Ctrl+K F` | Format | SQL |
| `Ctrl+K D` | Switch database | SQL |
| `Ctrl+K C` | Clear results | SQL |

---

## Raccourcis Clavier

### TDAH Base (Tous les Profiles)

#### Mode Focus & Thèmes

| Raccourci | Action |
|-----------|--------|
| `Alt+F` | Toggle Zen Mode (DeepFocus) |
| `Ctrl+K Z` | Toggle Zen Mode (alternative) |
| `Alt+T` | Select Theme (Minimal/Twilight Soft/Hard) |

#### Git & Version Control

| Raccourci | Action |
|-----------|--------|
| `Ctrl+K Ctrl+C` | Git Commit |
| `Ctrl+K Ctrl+S` | Git Sync (pull + push) |
| `Ctrl+K Ctrl+P` | Git Push |
| `Ctrl+G` | Open Repository |

#### Navigation

| Raccourci | Action |
|-----------|--------|
| `Ctrl+Shift+F` | Find in Files |
| `Ctrl+Shift+E` | Explorer View |
| `Ctrl+Shift+G` | Source Control View |
| `Ctrl+Shift+D` | Debug View |
| `Ctrl+J` | Toggle Panel |
| `Alt+1` | Focus Terminal |
| `Alt+2` | Focus Editor |

#### Utilitaires

| Raccourci | Action |
|-----------|--------|
| `Ctrl+K X` | Clear All Notifications |
| `Ctrl+K U` | Open Settings JSON |

### Cheatsheet Complet

Consultez [SHORTCUTS-CHEATSHEET.md](../docs/SHORTCUTS-CHEATSHEET.md) pour la liste exhaustive avec raccourcis par profile.

---

## Extensions

### TDAH Core (11) - Héritées par Tous

| Extension | Purpose |
|-----------|---------|
| `n3rds-inc.pomodoro-timer-focus` | Gestion hyperfocus (25 min sessions) |
| `johnpapa.vscode-peacock` | Différenciation workspaces par couleur |
| `gruntfuggly.todo-tree` | Centralisation TODOs/FIXME |
| `alefragnani.bookmarks` | Ancres cognitives dans le code |
| `alefragnani.project-manager` | Switch rapide entre projets |
| `spmeesseman.vscode-taskexplorer` | Vue arborescente des tasks |
| `seunlanlege.action-buttons` | Boutons status bar personnalisés |
| `hbenl.vscode-test-explorer` | Vue unifiée des tests |
| `usernamehw.errorlens` | Erreurs inline (feedback immédiat) |
| `eamodio.gitlens` | Annotations Git inline |
| `esbenp.prettier-vscode` | Formatage automatique |

### Extensions Système

| Extension | Purpose |
|-----------|---------|
| `VSpaceCode.whichkey` | Menu hiérarchique raccourcis (Ctrl+K) |
| `streetsidesoftware.code-spell-checker` | Correction orthographique EN |
| `streetsidesoftware.code-spell-checker-french` | Correction orthographique FR |

---

## Configuration Which Key

Which Key affiche un menu hiérarchique après `Ctrl+K` (délai 750ms).

### Structure du Menu

```
Ctrl+K → (750ms)
│
├── g - Git
│   ├── c - Commit
│   ├── s - Sync
│   ├── p - Push
│   └── o - Open Repository
│
├── t - Tasks
│   ├── r - Run Task
│   └── l - List Tasks
│
├── n - Navigation
│   ├── e - Explorer
│   ├── g - Git/SCM
│   ├── d - Debug
│   └── f - Find in Files
│
├── x - Utility
│   ├── c - Clear Notifications
│   └── u - Open Settings JSON
│
├── z - Zen Mode
└── f - Format Document
```

### Configuration

Ajoutée automatiquement dans `settings.json` (voir `config/settings-whichkey-actionbuttons.json`).

---

## Boutons Status Bar

3 boutons personnalisés à **droite** de la status bar :

| Bouton | Action | Tooltip |
|--------|--------|---------|
| **📋 Shortcuts** | Ouvre SHORTCUTS-CHEATSHEET.md | Aide-mémoire raccourcis |
| **🎯 Focus** | Toggle Zen Mode | Active/Désactive mode concentration |
| **👤 Profile** | Menu profiles | Switch entre profiles |

### Configuration

Fournis par l'extension `seunlanlege.action-buttons` (voir `config/settings-whichkey-actionbuttons.json`).

---

## Thèmes TDAH

3 thèmes optimisés inclus dans l'extension TDAH (v1.2.0).

### 🌅 TDAH Minimal - Gris/Bleu Pastel

**Usage** : Travail normal, journée standard

**Palette** :
- Base : Monochrome (gris sur fond sombre)
- Keywords & Strings : Bleu pastel (#89CFF0)
- Contraste : Équilibré

### 🌆 TDAH Twilight Soft

**Usage** : Fin de journée, fatigue oculaire

**Palette** :
- Luminosité réduite
- Tons doux, moins de contraste
- Moins de fatigue visuelle

### 🌃 TDAH Twilight Hard

**Usage** : Mode nuit, Hyperfocus maximum

**Palette** :
- Très sombre
- Seule la ligne courante est colorée
- Distractions minimales

### Basculer entre Thèmes

- **Alt+T** : Ouvre le sélecteur de thème
- Sélectionner le thème approprié

---

## Correction Orthographique

### Configuration Bilingue FR+EN

```json
{
  "cSpell.language": "en,fr"
}
```

### Dictionnaires Techniques Pré-Configurés

Tous ajoutés dans le Default Profile (`cSpell.userWords`) :

#### Base VS Code
`vscode`, `keybinding`, `intellisense`, `markdown`

#### DevOps
`kubectl`, `helm`, `namespace`, `deployment`, `groovy`, `jenkinsfile`, `dockerfile`, `yaml`

#### CSharp
`dotnet`, `nuget`, `omnisharp`, `csharp`, `linq`, `async`, `await`

#### PowerShell
`pester`, `cmdlet`, `param`, `pwsh`, `runspace`

#### SQL
`sqlserver`, `oracle`, `varchar`, `datetime`, `mssql`, `tablespace`, `plsql`

### Extensions Requises

```powershell
code --install-extension streetsidesoftware.code-spell-checker
code --install-extension streetsidesoftware.code-spell-checker-french
```

---

## ADR - Décisions d'Architecture

Toutes les décisions de design sont documentées dans `../docs/adr/`.

### Principales ADR

| ADR | Titre | Résumé |
|-----|-------|--------|
| [0000](../docs/adr/0000-tdah-config-plan-historical.md) | TDAH Config Plan | Création TDAH/DeepFocus profiles avec 3 thèmes |
| [0001](../docs/adr/0001-settings-sync-adoption.md) | Settings Sync Adoption | Migration vers Settings Sync natif VS Code |
| [0002](../docs/adr/0002-font-differentiation.md) | Font Differentiation | Fira Code (humain) vs Courier New (machine) |
| [0003](../docs/adr/0003-script-consolidation.md) | Script Consolidation | Consolidation 7 scripts → 1 avec actions |
| [0004](../docs/adr/0004-tdah-extensions-strategy.md) | TDAH Extensions Strategy | 11 extensions TDAH Core pour ADHD/ASD |
| [0005](../docs/adr/0005-extensions-profiles-deepfocus.md) | Extensions & DeepFocus | Extensions par profile + shortcuts Focus |
| [0006](../docs/adr/0006-minimal-ui-inheritance.md) | Minimal UI & Inheritance | Architecture héritage profiles (85% réduction) |

---

## Support et Dépannage

### Documentation

- [Guide d'Installation](../INSTALLATION-GUIDE.md) - Installation step-by-step
- [Cheatsheet Raccourcis](../docs/SHORTCUTS-CHEATSHEET.md) - Aide-mémoire
- [ADR](../docs/adr/) - Décisions d'architecture

### Walkthrough Interactif

Après installation de l'extension TDAH :

`Ctrl+Shift+P` → "Welcome: Open Walkthrough" → "TDAH Profile - Getting Started"

### Problèmes Courants

#### Extensions non chargées

```powershell
code --list-extensions | Select-String -Pattern "tdah|peacock|pomodoro"
```

Réinstaller si manquant.

#### Thèmes non disponibles

```powershell
code --list-extensions | Select-String -Pattern "tdah-theme"
```

Réinstaller le VSIX :

```powershell
cd ../tdah-extension
code --install-extension tdah-theme-minimal-1.2.0.vsix --force
```

#### Which Key ne s'affiche pas

Vérifier `settings.json` : `"whichkey.delay": 750`

#### Boutons Status Bar manquants

Vérifier `actionButtons` dans `settings.json` et que l'extension `seunlanlege.action-buttons` est installée.

---

## Contribuer

### Structure des Fichiers

```
profiles-source/
├── *.code-profile         # Profiles importables
├── config/
│   ├── keybindings-*.json # Keybindings par profile
│   ├── settings-*.json    # Settings par profile
│   └── settings-whichkey-actionbuttons.json
├── extensions/
│   └── *.extensions.json  # Listes extensions par profile
└── README.md              # Cette documentation
```

### Ajouter un Nouveau Profile

1. Créer `NewProfile.code-profile` avec icône Codicon
2. Créer `config/keybindings-newprofile.json`
3. Créer `config/settings-newprofile.json`
4. Créer `extensions/newprofile.extensions.json`
5. Documenter dans ce README
6. Ajouter dans SHORTCUTS-CHEATSHEET.md
7. Créer ADR si nécessaire

---

## Licence

MIT - Voir [LICENSE](../LICENSE)

---

_Dernière mise à jour : Décembre 2025 - Version 1.2.0_

**Bon développement avec TDAH ! 🚀**
