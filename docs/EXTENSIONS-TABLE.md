# Extensions par Profil - Tableau Récapitulatif

## 📦 Extensions Installées par Profil

### Légende
- ✅ = Inclus dans le profil
- ⭐ = Extension TDAH Core (tous profils)

---

## Tableau Comparatif

| Extension | ID | Default | C#-Cake | PowerShell | Helm-K8s | Jenkins | SQL |
|-----------|---|:-------:|:-------:|:----------:|:--------:|:-------:|:---:|
| **⭐ TDAH Core** | | | | | | | |
| Pomodoro Timer | `n3rds-inc.pomodoro-timer-focus` | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| Peacock | `johnpapa.vscode-peacock` | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| Todo Tree | `gruntfuggly.todo-tree` | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| Bookmarks | `alefragnani.bookmarks` | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| Project Manager | `alefragnani.project-manager` | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| Task Explorer | `spmeesseman.vscode-taskexplorer` | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| Action Buttons | `seunlanlege.action-buttons` | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| Error Lens | `usernamehw.errorlens` | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| GitLens | `eamodio.gitlens` | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| Test Explorer | `hbenl.vscode-test-explorer` | ✅ | ✅ | ✅ | ✅ | ✅ | |
| Prettier | `esbenp.prettier-vscode` | ✅ | | | | | |
| **C# / .NET** | | | | | | | |
| C# | `ms-dotnettools.csharp` | | ✅ | | | | |
| C# Dev Kit | `ms-dotnettools.csdevkit` | | ✅ | | | | |
| Cake | `cake-build.cake-vscode` | | ✅ | | | | |
| NuGet Package Manager | `jmrog.vscode-nuget-package-manager` | | ✅ | | | | |
| .NET Test Explorer | `formulahendry.dotnet-test-explorer` | | ✅ | | | | |
| C# Extensions | `kreativ-software.csharpextensions` | | ✅ | | | | |
| **PowerShell** | | | | | | | |
| PowerShell | `ms-vscode.powershell` | | | ✅ | | | |
| Pester Test | `pspester.pester-test` | | | ✅ | | | |
| Inline Values PS | `tylerleonhardt.vscode-inline-values-powershell` | | | ✅ | | | |
| **DevOps / K8s** | | | | | | | |
| Kubernetes Tools | `ms-kubernetes-tools.vscode-kubernetes-tools` | | | | ✅ | | |
| Docker | `ms-azuretools.vscode-docker` | | | | ✅ | | |
| YAML | `redhat.vscode-yaml` | | | | ✅ | | |
| Helm | `tim-koehler.helm` | | | | ✅ | | |
| Terraform | `HashiCorp.terraform` | | | | ✅ | | |
| Runme (DevOps Notebooks) | `stateful.runme` | | | | ✅ | ✅ | |
| K8s YAML Formatter | `kennylong.kubernetes-yaml-formatter` | | | | ✅ | | |
| **Jenkins / CI** | | | | | | | |
| Log Highlighter | `emilast.LogFileHighlighter` | | | | | ✅ | |
| Jenkins Pipeline Linter | `janjoerke.jenkins-pipeline-linter-connector` | | | | | ✅ | |
| Groovy Guru | `DontShaveTheYak.groovy-guru` | | | | | ✅ | |
| **SQL / Database** | | | | | | | |
| SQL Server (MSSQL) | `ms-mssql.mssql` | | | | | | ✅ |
| SQL Database Projects | `ms-mssql.sql-database-projects-vscode` | | | | | | ✅ |
| Database Client | `cweijan.vscode-database-client2` | | | | | | ✅ |
| Oracle SQL Developer | `Oracle.sql-developer` | | | | | | ✅ |
| Prettier SQL | `inferrinizzard.prettier-sql-vscode` | | | | | | ✅ |
| Rainbow CSV | `mechatroner.rainbow-csv` | | | | | | ✅ |
| ERD Editor | `dineug.vuerd-vscode` | | | | | | ✅ |

---

## 📊 Résumé par Profil

| Profil | Extensions TDAH | Extensions Spécifiques | Total |
|--------|-----------------|----------------------|-------|
| **Default** | 11 | 0 | 11 |
| **C#-Cake** | 10 | 6 | 16 |
| **PowerShell-Core** | 10 | 3 | 13 |
| **Helm-K8s** | 10 | 7 | 17 |
| **Jenkins** | 10 | 4 | 14 |
| **SQL-Server-Oracle** | 9 | 7 | 16 |

---

## 🔧 Installation Rapide

### Toutes les Extensions TDAH Core

```powershell
# Extensions TDAH universelles
$tdahCore = @(
    "n3rds-inc.pomodoro-timer-focus",
    "johnpapa.vscode-peacock",
    "gruntfuggly.todo-tree",
    "alefragnani.bookmarks",
    "alefragnani.project-manager",
    "spmeesseman.vscode-taskexplorer",
    "seunlanlege.action-buttons",
    "usernamehw.errorlens",
    "eamodio.gitlens",
    "hbenl.vscode-test-explorer",
    "esbenp.prettier-vscode"
)

$tdahCore | ForEach-Object { code --install-extension $_ }
```

### Par Profil

```powershell
# C# / .NET
$csharp = @("ms-dotnettools.csharp", "ms-dotnettools.csdevkit", "cake-build.cake-vscode", "jmrog.vscode-nuget-package-manager", "formulahendry.dotnet-test-explorer", "kreativ-software.csharpextensions")
$csharp | ForEach-Object { code --install-extension $_ }

# PowerShell
$pwsh = @("ms-vscode.powershell", "pspester.pester-test", "tylerleonhardt.vscode-inline-values-powershell")
$pwsh | ForEach-Object { code --install-extension $_ }

# Helm / K8s / DevOps
$devops = @("ms-kubernetes-tools.vscode-kubernetes-tools", "ms-azuretools.vscode-docker", "redhat.vscode-yaml", "tim-koehler.helm", "HashiCorp.terraform", "stateful.runme", "kennylong.kubernetes-yaml-formatter")
$devops | ForEach-Object { code --install-extension $_ }

# Jenkins
$jenkins = @("emilast.LogFileHighlighter", "janjoerke.jenkins-pipeline-linter-connector", "DontShaveTheYak.groovy-guru", "stateful.runme")
$jenkins | ForEach-Object { code --install-extension $_ }

# SQL
$sql = @("ms-mssql.mssql", "ms-mssql.sql-database-projects-vscode", "cweijan.vscode-database-client2", "Oracle.sql-developer", "inferrinizzard.prettier-sql-vscode", "mechatroner.rainbow-csv", "dineug.vuerd-vscode")
$sql | ForEach-Object { code --install-extension $_ }
```

---

## 🎯 Raccourcis Focus TDAH

| Raccourci | Action | Description |
|-----------|--------|-------------|
| `Alt+F` | Toggle Zen Mode | **DeepFocus** - Concentration maximale |
| `Alt+T` | Select Theme | Switch Minimal ↔ Twilight Soft ↔ Twilight Hard |
| `Alt+1` | Focus Terminal | Accès rapide terminal |
| `Alt+2` | Focus Editor | Retour à l'éditeur |
| `Ctrl+K Z` | Toggle Zen Mode | Raccourci legacy |

---

## 📁 Fichiers Extensions.json

Chaque profil a son fichier dans `profiles-source/extensions/` :
- `default.extensions.json`
- `csharp-cake.extensions.json`
- `powershell-core.extensions.json`
- `helm-k8s.extensions.json`
- `jenkins.extensions.json`
- `sql-server-oracle.extensions.json`

Ces fichiers peuvent être copiés dans `.vscode/extensions.json` de vos projets pour recommander les extensions appropriées.
