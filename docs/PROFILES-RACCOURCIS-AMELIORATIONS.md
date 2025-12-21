# 📚 Documentation des Profils TDAH VS Code

## 📋 Table des matières

1. [Vue d'ensemble](#vue-densemble)
2. [Profils disponibles](#profils-disponibles)
3. [Raccourcis clavier par profil](#raccourcis-clavier-par-profil)
4. [Extensions par profil](#extensions-par-profil)
5. [Matrice de compatibilité](#matrice-de-compatibilité)

---

## 🎯 Vue d'ensemble

### Profils installés

| ID | Nom | Usage | Thème |
|----|-----|-------|-------|
| `tdah` | **TDAH** | Profil quotidien (DÉFAUT) | TDAH Minimal |
| `deepfocus` | **DeepFocus** | Concentration maximale | Twilight Soft |
| `twilight` | **Twilight** | Mode ultra sombre | Twilight Hard |
| `devops` | **DevOps** | K8s/Jenkins/Docker | TDAH Minimal |

### Thèmes disponibles

| Thème | Description | Usage recommandé |
|-------|-------------|------------------|
| **TDAH Minimal** | Gris/Bleu pastel minimaliste | Travail quotidien |
| **TDAH Twilight Soft** | Version adoucie | Mode DeepFocus |
| **TDAH Twilight Hard** | Ultra sombre (`#0D0D0D`) | Mode nuit / Twilight |

---

## ⌨️ Raccourcis clavier HARMONISÉS

### 🔄 Git (Alt+G) - TOUS LES PROFILS

| Raccourci | Commande | Description |
|-----------|----------|-------------|
| `Alt+G C` | `git.commit` | Commit |
| `Alt+G S` | `git.sync` | Synchroniser |
| `Alt+G P` | `git.push` | Push |
| `Alt+G U` | `git.pull` | Pull |
| `Alt+G O` | `git.openRepository` | Ouvrir dépôt |
| `Alt+G B` | `git.checkout` | Changer de branche |
| `Alt+G L` | `git.viewHistory` | Voir historique |
| `Alt+G D` | `git.openChange` | Voir diff |

### 🎨 Interface TDAH (Alt+...) - TOUS LES PROFILS

| Raccourci | Action | Bénéfice TDAH |
|-----------|--------|---------------|
| `Alt+S` | StatusBar on/off | Réduction visuelle |
| `Alt+A` | ActivityBar on/off | Réduction visuelle |
| `Alt+T` | Sélecteur de thème | Changement rapide |
| `Alt+H` | Fermer tous les éditeurs | Reset mental |
| `Alt+F` | Mode Zen (Focus) | Concentration max |
| `Alt+P` | Palette de commandes | Accès rapide |
| `Alt+E` | Vue Explorer | Navigation |
| `Alt+R` | Recharger fenêtre | Reset |
| `Alt+M` | Minimap on/off | Réduction distraction |
| `Alt+,` | Settings JSON | Configuration |

### 🔧 Productivité (Ctrl+...)

| Raccourci | Action |
|-----------|--------|
| `Ctrl+K Z` | Mode Zen |
| `Ctrl+K X` | Effacer notifications |
| `Ctrl+J` | Basculer panneau |
| `Ctrl+Shift+Alt+I` | Copilot nouvelle fenêtre |

---

## 📦 Raccourcis spécifiques par profil

### 🟣 C# (Alt+C)

| Raccourci | Action |
|-----------|--------|
| `Alt+C B` | Build |
| `Alt+C R` | Run |
| `Alt+C T` | Test |
| `Alt+C D` | Debug |
| `Alt+C F` | Format |

### 🟢 Kubernetes/Helm (Alt+K)

| Raccourci | Action |
|-----------|--------|
| `Alt+K A` | kubectl apply |
| `Alt+K G` | kubectl get |
| `Alt+K L` | kubectl logs |
| `Alt+K D` | helm deploy |
| `Alt+K T` | helm template |
| `Alt+K F` | Format YAML |

### 🟠 Jenkins (Alt+J)

| Raccourci | Action |
|-----------|--------|
| `Alt+J B` | Trigger build |
| `Alt+J L` | View logs |
| `Alt+J A` | Abort build |
| `Alt+J S` | Build status |
| `Alt+J F` | Format Groovy |

### 🔵 PowerShell (Alt+W)

| Raccourci | Action |
|-----------|--------|
| `Alt+W E` | Execute script |
| `Alt+W N` | Nouveau fichier |
| `Alt+W S` | Sauvegarder |
| `Alt+W F` | Format |
| `Alt+W L` | Toggle panel |

### 🟡 SQL (Alt+Q)

| Raccourci | Action |
|-----------|--------|
| `Alt+Q E` | Execute query |
| `Alt+Q F` | Format SQL |
| `Alt+Q D` | Switch database |
| `Alt+Q C` | Clear results |

### 🐳 Docker (Alt+D) - DevOps

| Raccourci | Action |
|-----------|--------|
| `Alt+D B` | docker build |
| `Alt+D U` | docker up |
| `Alt+D D` | docker down |

---

## 📦 Extensions par profil

### TDAH Default (Recommandé)
- `usernamehw.errorlens` - Error Lens
- `aaron-bond.better-comments` - Better Comments
- `wayou.vscode-todo-highlight` - TODO Highlight
- `eamodio.gitlens` - GitLens
- `esbenp.prettier-vscode` - Prettier

### C#-Cake
- `ms-dotnettools.csharp`
- `cake-build.cake-vscode`
- `jmrog.vscode-nuget-package-manager`

### Helm-K8s
- `ms-kubernetes-tools.vscode-kubernetes-tools`
- `ms-azuretools.vscode-docker`
- `redhat.vscode-yaml`
- `tim-koehler.helm`

### Jenkins
- `emilast.LogFileHighlighter`
- `ivory-lab.jenkinsfile-support`

### PowerShell
- `ms-vscode.powershell`

### SQL
- `ms-mssql.mssql`
- `cweijan.vscode-database-client2`

### DevOps (Consolidé)
- `ms-kubernetes-tools.vscode-kubernetes-tools`
- `tim-koehler.helm-intellisense`
- `ms-azuretools.vscode-docker`
- `redhat.vscode-yaml`
- `esbenp.prettier-vscode`
- `ivory-lab.jenkinsfile-support`
- `emilast.LogFileHighlighter`
- `eamodio.gitlens`

---

## 📊 Matrice de compatibilité des raccourcis

| Préfixe | TDAH | DeepFocus | Twilight | DevOps | C# | Helm | Jenkins | PS | SQL |
|---------|------|-----------|----------|--------|-----|------|---------|-----|-----|
| `Alt+G` | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| `Alt+S/A/T` | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| `Alt+H/F/P/E/R/M` | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| `Alt+C` | - | - | - | - | ✅ | - | - | - | - |
| `Alt+K` | - | - | - | ✅ | - | ✅ | - | - | - |
| `Alt+J` | - | - | - | ✅ | - | - | ✅ | - | - |
| `Alt+D` | - | - | - | ✅ | - | - | - | - | - |
| `Alt+W` | - | - | - | - | - | - | - | ✅ | - |
| `Alt+Q` | - | - | - | - | - | - | - | - | ✅ |

---

## 🔧 Configuration Settings Sync

```json
{
    "settingsSync.ignoredSettings": [
        "window.zoomLevel",
        "terminal.integrated.defaultProfile.windows"
    ],
    "settingsSync.ignoredExtensions": [],
    "settingsSync.keybindingsPerPlatform": true
}
```

---

## 🧪 Tests

Exécuter les tests Pester :
```powershell
Invoke-Pester -Path .\tests\Test-TDAHProfiles.Tests.ps1
```

---

*Document mis à jour le 2024-12-19*
*Tous les raccourcis harmonisés avec Alt+G pour Git*

---

## ⌨️ Raccourcis clavier par profil

### 🔄 Raccourcis communs (tous les profils)

Ces raccourcis sont partagés par tous les profils :

| Raccourci | Commande | Description |
|-----------|----------|-------------|
| `Ctrl+K Ctrl+C` | `git.commit` | Commit Git |
| `Ctrl+K Ctrl+S` | `git.sync` | Synchroniser Git |
| `Ctrl+K Ctrl+P` | `git.push` | Push Git |
| `Ctrl+G` | `git.openRepository` | Ouvrir dépôt Git |
| `Ctrl+K Z` | `workbench.action.toggleZenMode` | Mode Zen |
| `Ctrl+K X` | `notifications.clearAll` | Effacer notifications |
| `Ctrl+K U` | `workbench.action.openSettingsJson` | Ouvrir settings.json |
| `Ctrl+Shift+F` | `workbench.action.findInFiles` | Recherche dans fichiers |
| `Ctrl+Shift+E` | `workbench.view.explorer` | Vue Explorer |
| `Ctrl+Shift+G` | `workbench.view.scm` | Vue Source Control |
| `Ctrl+Shift+D` | `workbench.view.debug` | Vue Debug |
| `Ctrl+J` | `workbench.action.togglePanel` | Basculer panneau |

### 🔷 Profil TDAH Default (Recommandé comme défaut)

Raccourcis TDAH optimisés (ADR 0000) :

| Raccourci | Commande | Description |
|-----------|----------|-------------|
| `Alt+G C` | `git.commit` | Commit Git |
| `Alt+G S` | `git.sync` | Synchroniser Git |
| `Alt+G P` | `git.push` | Push Git |
| `Alt+G O` | `git.openRepository` | Ouvrir dépôt Git |
| `Alt+S` | `toggleStatusbarVisibility` | Afficher/Masquer StatusBar |
| `Alt+A` | `toggleActivityBarVisibility` | Afficher/Masquer ActivityBar |
| `Alt+T` | `selectTheme` | Sélecteur de thème |
| `Ctrl+Shift+Alt+I` | `chat.openInNewWindow` | Copilot dans nouvelle fenêtre |
| `Alt+,` | `openSettingsJson` | Ouvrir settings.json |
| `Ctrl+K Z` | `toggleZenMode` | Mode Zen |
| `Ctrl+K X` | `notifications.clearAll` | Effacer notifications |
| `Ctrl+J` | `togglePanel` | Basculer panneau |

---

### 🟣 Profil C#-Cake

Raccourcis spécifiques au développement C# :

| Raccourci | Commande | Contexte |
|-----------|----------|----------|
| `Ctrl+K B` | Task: `build` | Fichier C# |
| `Ctrl+K R` | Task: `run` | Fichier C# |
| `Ctrl+K T` | Task: `test` | Fichier C# |
| `Ctrl+K D` | `debug.start` | Fichier C# (hors debug) |
| `Ctrl+K F` | `formatDocument` | Fichier C# |

**Extensions** :
- `ms-dotnettools.csharp` - C# for Visual Studio Code
- `cake-build.cake-vscode` - Cake Build
- `jmrog.vscode-nuget-package-manager` - NuGet Package Manager

---

### 🟢 Profil Helm-K8s

Raccourcis pour Kubernetes et Helm :

| Raccourci | Commande | Contexte |
|-----------|----------|----------|
| `Ctrl+K A` | Task: `kubectl-apply` | Fichier YAML |
| `Ctrl+K V` | Task: `kubectl-get` | Tout fichier |
| `Ctrl+K L` | Task: `kubectl-logs` | Tout fichier |
| `Ctrl+K D` | Task: `helm-deploy` | Fichier YAML |
| `Ctrl+K F` | `formatDocument` | Fichier YAML |

**Extensions** :
- `ms-kubernetes-tools.vscode-kubernetes-tools` - Kubernetes
- `ms-azuretools.vscode-docker` - Docker
- `redhat.vscode-yaml` - YAML Language Support
- `tim-koehler.helm` - Helm Intellisense

---

### 🟠 Profil Jenkins

Raccourcis pour Jenkins CI/CD :

| Raccourci | Commande | Contexte |
|-----------|----------|----------|
| `Ctrl+K J` | Task: `trigger-build` | Tout fichier |
| `Ctrl+K L` | Task: `view-logs` | Tout fichier |
| `Ctrl+K A` | Task: `abort-build` | Tout fichier |
| `Ctrl+K S` | Task: `build-status` | Tout fichier |
| `Ctrl+K F` | `formatDocument` | Fichier Groovy |

**Extensions** :
- `emilast.LogFileHighlighter` - Log File Highlighter

---

### 🔵 Profil PowerShell-Core

Raccourcis pour scripts PowerShell :

| Raccourci | Commande | Contexte |
|-----------|----------|----------|
| `Ctrl+K E` | Task: `execute-script` | Fichier PowerShell |
| `Ctrl+K N` | `newUntitledFile` | Fichier PowerShell |
| `Ctrl+K S` | `files.save` | Fichier PowerShell |
| `Ctrl+K F` | `formatDocument` | Fichier PowerShell |
| `Ctrl+K L` | `togglePanel` | Fichier PowerShell |

**Extensions** :
- `ms-vscode.powershell` - PowerShell

---

### 🟡 Profil SQL-Server-Oracle

Raccourcis pour bases de données :

| Raccourci | Commande | Contexte |
|-----------|----------|----------|
| `Ctrl+K E` | Task: `execute-query` | Fichier SQL |
| `Ctrl+K F` | `formatDocument` | Fichier SQL |
| `Ctrl+K D` | Task: `switch-database` | Fichier SQL |
| `Ctrl+K C` | Task: `clear-results` | Fichier SQL |

**Extensions** :
- `ms-mssql.mssql` - SQL Server (mssql)
- `cweijan.vscode-database-client2` - Database Client

---

### 🎯 Profil DevOps (install.ps1)

Profil consolidé défini dans `install.ps1` :

| Raccourci | Commande | Contexte |
|-----------|----------|----------|
| `Ctrl+K Ctrl+A` | Task: `kubectl-apply` | Fichier YAML |
| `Ctrl+K Ctrl+G` | Task: `kubectl-get` | Tout fichier |
| `Ctrl+K Ctrl+L` | Task: `kubectl-logs` | Tout fichier |
| `Ctrl+K Ctrl+D` | Task: `helm-deploy` | Fichier YAML |
| `Ctrl+K Ctrl+T` | Task: `helm-template` | Fichier YAML |
| `Ctrl+K Ctrl+J` | Task: `trigger-build` | Tout fichier |
| `Ctrl+K Ctrl+V` | Task: `view-logs` | Tout fichier |
| `Ctrl+K Ctrl+B` | Task: `build-status` | Tout fichier |
| `Ctrl+K Ctrl+R` | Task: `docker-build` | Dockerfile |
| `Ctrl+K Ctrl+U` | Task: `docker-up` | Tout fichier |

**Extensions DevOps** :
- `ms-kubernetes-tools.vscode-kubernetes-tools`
- `tim-koehler.helm-intellisense`
- `ms-azuretools.vscode-docker`
- `redhat.vscode-yaml`
- `esbenp.prettier-vscode`
- `ivory-lab.jenkinsfile-support`
- `emilast.LogFileHighlighter`
- `eamodio.gitlens`

---

## ✅ Améliorations implémentées

### 1. ✅ TDAH comme profil par défaut
- Le profil `TDAH` est maintenant le profil principal recommandé
- Installation automatique via `./install.ps1`

### 2. ✅ Raccourcis harmonisés avec Alt+G
- Tous les profils utilisent maintenant `Alt+G` pour Git
- Nouveaux préfixes : `Alt+C` (C#), `Alt+K` (K8s), `Alt+J` (Jenkins), `Alt+W` (PS), `Alt+Q` (SQL), `Alt+D` (Docker)

### 3. ✅ Extensions ajoutées
- Error Lens, Better Comments, TODO Highlight ajoutés au profil Default
- GitLens ajouté partout

### 4. ✅ Nouveaux raccourcis TDAH
- `Alt+H/F/P/E/R/M` implémentés pour l'interface

### 5. ✅ Thème Twilight amélioré
- Profil Twilight avec background ultra sombre `#0D0D0D`
- Accents secondaires : vert `#90EE90` et orange `#FFB366`

### 7. ✅ Settings Sync configuré
- Configuration recommandée documentée

### 8. ✅ Matrice de compatibilité
- Tableau de compatibilité disponible ci-dessus

### 9. ✅ Tests Pester créés
- `tests/Test-TDAHProfiles.Tests.ps1`

### 10. ✅ QUICKSTART.md créé
- Guide de démarrage rapide disponible

---

## 📝 Actions restantes

| Priorité | Action | Complexité |
|----------|--------|------------|
| 🟡 Moyenne | Créer variante "Light TDAH" | Moyenne |
| 🟢 Basse | Centraliser définitions dans package.json | Moyenne |

---

*Document mis à jour le 2024-12-19*
*Toutes les améliorations principales ont été implémentées*
