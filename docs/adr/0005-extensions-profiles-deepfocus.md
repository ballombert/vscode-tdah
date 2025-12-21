# ADR-0005: Extensions et Configuration TDAH par Profil

**Date:** 2024-12-19  
**Statut:** Accepté  
**Contexte:** Standardisation des extensions et modes de focus pour tous les profils VS Code TDAH

## Contexte

Suite à l'ADR-0004 sur la stratégie des extensions TDAH, nous devons :
1. Standardiser les extensions par profil métier
2. Permettre le switch facile entre thèmes (Minimal → Twilight Soft → Twilight Hard)
3. Intégrer un mode DeepFocus accessible rapidement

## Décision

### 1. Structure des Extensions par Profil

Chaque profil contient désormais un fichier `extensions.json` dédié dans `profiles-source/extensions/`.

### 2. Extensions Communes (TDAH Core)

Toutes les extensions suivantes sont présentes dans **tous les profils** :

| Extension | ID | Rôle TDAH |
|-----------|---|-----------|
| **Pomodoro Timer** | `n3rds-inc.pomodoro-timer-focus` | Gestion hyperfocus |
| **Peacock** | `johnpapa.vscode-peacock` | Différenciation workspaces |
| **Todo Tree** | `gruntfuggly.todo-tree` | TODOs centralisés |
| **Bookmarks** | `alefragnani.bookmarks` | Points de repère |
| **Project Manager** | `alefragnani.project-manager` | Switch projets rapide |
| **Task Explorer** | `spmeesseman.vscode-taskexplorer` | Vue tasks visuelle |
| **Action Buttons** | `seunlanlege.action-buttons` | Boutons status bar |
| **Error Lens** | `usernamehw.errorlens` | Feedback erreurs inline |
| **GitLens** | `eamodio.gitlens` | Git amélioré |

### 3. Extensions Spécifiques par Profil

#### C#-Cake
- `ms-dotnettools.csharp` + `ms-dotnettools.csdevkit`
- `cake-build.cake-vscode`
- `jmrog.vscode-nuget-package-manager`
- `formulahendry.dotnet-test-explorer`
- `kreativ-software.csharpextensions`

#### PowerShell-Core
- `ms-vscode.powershell`
- `pspester.pester-test`
- `tylerleonhardt.vscode-inline-values-powershell`

#### Helm-K8s
- `ms-kubernetes-tools.vscode-kubernetes-tools`
- `ms-azuretools.vscode-docker`
- `redhat.vscode-yaml`
- `tim-koehler.helm`
- `HashiCorp.terraform`
- `stateful.runme` (DevOps Notebooks)
- `kennylong.kubernetes-yaml-formatter`

#### Jenkins
- `emilast.LogFileHighlighter`
- `janjoerke.jenkins-pipeline-linter-connector`
- `DontShaveTheYak.groovy-guru`
- `stateful.runme`

#### SQL-Server-Oracle
- `ms-mssql.mssql`
- `ms-mssql.sql-database-projects-vscode`
- `cweijan.vscode-database-client2`
- `Oracle.sql-developer`
- `inferrinizzard.prettier-sql-vscode`
- `mechatroner.rainbow-csv`
- `dineug.vuerd-vscode` (ERD Editor)

### 4. Raccourcis Clavier DeepFocus / Theme Switch

| Raccourci | Action | Description |
|-----------|--------|-------------|
| `Alt+F` | Toggle Zen Mode | **DeepFocus** - Concentration maximale |
| `Alt+T` | Select Theme | Switch entre TDAH Minimal / Twilight Soft / Twilight Hard |
| `Ctrl+K Z` | Toggle Zen Mode | Raccourci alternatif (legacy) |
| `Alt+1` | Focus Terminal | Accès rapide terminal |
| `Alt+2` | Focus Editor | Retour à l'éditeur |

### 5. Thèmes Disponibles

| Thème | Usage | Caractéristiques |
|-------|-------|------------------|
| **TDAH Minimal** | Travail normal | Contraste équilibré, bleu pastel |
| **TDAH Twilight Soft** | Fin de journée | Moins lumineux, moins de fatigue |
| **TDAH Twilight Hard** | Mode nuit / hyperfocus | Très sombre, minimum distraction |

## Conséquences

### Positives
- Configuration standardisée et maintenable
- Switch thème rapide via `Alt+T`
- Mode DeepFocus accessible via `Alt+F`
- Extensions optimisées par métier
- Fichiers `extensions.json` pour référence et automatisation

### Négatives
- Plus d'extensions = démarrage légèrement plus lent
- Nécessite l'installation manuelle des nouvelles extensions

## Extensions à Installer Manuellement

```powershell
# TDAH Core
code --install-extension n3rds-inc.pomodoro-timer-focus
code --install-extension johnpapa.vscode-peacock
code --install-extension gruntfuggly.todo-tree
code --install-extension alefragnani.bookmarks
code --install-extension alefragnani.project-manager
code --install-extension spmeesseman.vscode-taskexplorer
code --install-extension seunlanlege.action-buttons
code --install-extension usernamehw.errorlens
code --install-extension eamodio.gitlens
code --install-extension hbenl.vscode-test-explorer
code --install-extension esbenp.prettier-vscode

# C# / .NET
code --install-extension ms-dotnettools.csharp
code --install-extension ms-dotnettools.csdevkit
code --install-extension kreativ-software.csharpextensions
code --install-extension formulahendry.dotnet-test-explorer

# PowerShell
code --install-extension ms-vscode.powershell
code --install-extension pspester.pester-test
code --install-extension tylerleonhardt.vscode-inline-values-powershell

# DevOps / K8s
code --install-extension HashiCorp.terraform
code --install-extension stateful.runme
code --install-extension kennylong.kubernetes-yaml-formatter

# Jenkins
code --install-extension DontShaveTheYak.groovy-guru

# SQL
code --install-extension ms-mssql.sql-database-projects-vscode
code --install-extension Oracle.sql-developer
code --install-extension inferrinizzard.prettier-sql-vscode
code --install-extension mechatroner.rainbow-csv
code --install-extension dineug.vuerd-vscode
```

## Références

- [ADR-0004: Stratégie Extensions TDAH](0004-tdah-extensions-strategy.md)
- [ADR-0002: Font Differentiation](0002-font-differentiation.md)
