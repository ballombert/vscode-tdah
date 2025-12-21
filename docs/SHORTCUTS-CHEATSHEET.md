# Aide-Mémoire Raccourcis - Profiles TDAH VS Code

Consultez ce document à tout moment via le bouton **📋 Shortcuts** dans la status bar.

---

## 📌 Table des Matières

- [TDAH Base (Profile Default)](#tdah-base-profile-default)
- [DevOps Profile](#devops-profile)
- [CSharp-Cake Profile](#csharp-cake-profile)
- [PowerShell-Core Profile](#powershell-core-profile)
- [SQL-Server-Oracle Profile](#sql-server-oracle-profile)

---

## TDAH Base (Profile Default)

**Hérité par tous les profiles spécialisés**

### 🎯 Mode Focus & Thèmes

| Raccourci | Action | Description |
|-----------|--------|-------------|
| `Alt+F` | Toggle Zen Mode | Mode concentration maximale (DeepFocus) |
| `Ctrl+K Z` | Toggle Zen Mode | Alternative pour Zen Mode |
| `Alt+T` | Select Theme | Ouvre le sélecteur de thème (Minimal / Twilight Soft / Twilight Hard) |

### 🔀 Git & Version Control

| Raccourci | Action | Description |
|-----------|--------|-------------|
| `Ctrl+K Ctrl+C` | Git Commit | Commit les changements staged |
| `Ctrl+K Ctrl+S` | Git Sync | Synchronise avec le remote (pull + push) |
| `Ctrl+K Ctrl+P` | Git Push | Push vers le remote |
| `Ctrl+G` | Open Repository | Ouvre le sélecteur de repository Git |

### 🧭 Navigation

| Raccourci | Action | Description |
|-----------|--------|-------------|
| `Ctrl+Shift+F` | Find in Files | Recherche globale dans tous les fichiers |
| `Ctrl+Shift+E` | Explorer View | Affiche l'explorateur de fichiers |
| `Ctrl+Shift+G` | Source Control | Affiche la vue Git/SCM |
| `Ctrl+Shift+D` | Debug View | Affiche la vue de debug |
| `Ctrl+J` | Toggle Panel | Affiche/cache le panel inférieur |
| `Alt+1` | Focus Terminal | Focus rapide sur le terminal |
| `Alt+2` | Focus Editor | Focus rapide sur l'éditeur |

### ⚙️ Utilitaires

| Raccourci | Action | Description |
|-----------|--------|-------------|
| `Ctrl+K X` | Clear All Notifications | Efface toutes les notifications |
| `Ctrl+K U` | Open Settings JSON | Ouvre le fichier settings.json |

### 💡 Which Key

| Raccourci | Action | Description |
|-----------|--------|-------------|
| `Ctrl+K` (750ms) | Which Key Menu | Affiche le menu hiérarchique des raccourcis disponibles |

---

## DevOps Profile

**Icône:** $(cloud) | **Hérite de:** TDAH Base + ajouts spécifiques Helm/K8s/Jenkins

### ⚓ Kubernetes & Helm

| Raccourci | Action | Description |
|-----------|--------|-------------|
| `Ctrl+K A` | kubectl apply | Applique les ressources YAML (contexte: fichier YAML) |
| `Ctrl+K V` | kubectl get | Récupère les ressources |
| `Ctrl+K L` | Logs | Affiche les logs (Helm ou Jenkins selon contexte) |
| `Ctrl+K D` | Helm Deploy | Déploie le chart Helm (contexte: fichier YAML) |

### 🏗️ Jenkins CI/CD

| Raccourci | Action | Description |
|-----------|--------|-------------|
| `Ctrl+K J` | Trigger Build | Déclenche un build Jenkins |
| `Ctrl+K X` | Abort Build | Annule le build en cours |
| `Ctrl+K S` | Build Status | Affiche le statut du build |

### 📝 Formatage

| Raccourci | Action | Description |
|-----------|--------|-------------|
| `Ctrl+K F` | Format Document | Formate le fichier YAML ou Groovy |

---

## CSharp-Cake Profile

**Icône:** $(symbol-method) | **Hérite de:** TDAH Base + ajouts spécifiques C#/.NET

### 🔨 Build & Run

| Raccourci | Action | Description |
|-----------|--------|-------------|
| `Ctrl+K B` | Build | Build le projet C# (contexte: fichier .cs) |
| `Ctrl+K R` | Run | Exécute le projet |
| `Ctrl+K T` | Test | Exécute les tests unitaires |
| `Ctrl+K D` | Debug Start | Démarre le débogueur (si pas déjà en debug) |

### 📝 Formatage

| Raccourci | Action | Description |
|-----------|--------|-------------|
| `Ctrl+K F` | Format Document | Formate le fichier C# ou Cake |

---

## PowerShell-Core Profile

**Icône:** $(terminal-powershell) | **Hérite de:** TDAH Base + ajouts spécifiques PowerShell

### ⚡ Exécution & Tests

| Raccourci | Action | Description |
|-----------|--------|-------------|
| `Ctrl+K E` | Execute Script | Exécute le script PowerShell (contexte: fichier .ps1) |
| `Ctrl+K T` | Run Pester Tests | Exécute les tests Pester |

### 🎛️ Interface

| Raccourci | Action | Description |
|-----------|--------|-------------|
| `Ctrl+K P` | Toggle Panel | Affiche/cache le panel (spécifique PowerShell) |

### 📝 Formatage

| Raccourci | Action | Description |
|-----------|--------|-------------|
| `Ctrl+K F` | Format Document | Formate le fichier PowerShell (preset OTBS) |

---

## SQL-Server-Oracle Profile

**Icône:** $(database) | **Hérite de:** TDAH Base + ajouts spécifiques SQL

### 🗄️ Requêtes & Database

| Raccourci | Action | Description |
|-----------|--------|-------------|
| `Ctrl+K E` | Execute Query | Exécute la requête SQL (contexte: fichier .sql) |
| `Ctrl+K D` | Switch Database | Change de base de données active |
| `Ctrl+K C` | Clear Results | Efface les résultats de requête |

### 📝 Formatage

| Raccourci | Action | Description |
|-----------|--------|-------------|
| `Ctrl+K F` | Format Document | Formate le fichier SQL (via Prettier SQL) |

---

## 🎨 Thèmes TDAH Disponibles

Utilisez `Alt+T` pour basculer entre les 3 thèmes optimisés TDAH :

| Thème | Usage | Description |
|-------|-------|-------------|
| **TDAH Minimal** | Travail normal | Monochrome+ avec bleu pastel, contraste équilibré |
| **TDAH Twilight Soft** | Fin de journée | Luminosité réduite, moins de fatigue oculaire |
| **TDAH Twilight Hard** | Mode nuit/Hyperfocus | Très sombre, distractions minimales, ligne courante colorée uniquement |

---

## 🔧 Boutons Status Bar

Trois boutons sont disponibles à droite de la status bar :

| Bouton | Action | Raccourci Équivalent |
|--------|--------|----------------------|
| **📋 Shortcuts** | Ouvre ce document | - |
| **🎯 Focus** | Active le mode Zen | `Alt+F` |
| **👤 Profile** | Ouvre le menu des profiles | `Ctrl+Shift+P` → "Profiles" |

---

## 💡 Conseils TDAH

### Limites d'Onglets
- Maximum **6 onglets** par groupe pour réduire la surcharge cognitive
- Les onglets sales (modifiés) ne sont pas fermés automatiquement

### Which Key (Ctrl+K)
- Délai de **750ms** avant affichage du menu
- Menu hiérarchique : `g` (Git), `t` (Tasks), `n` (Navigation)
- Permet de découvrir les raccourcis sans mémorisation

### Mode Focus (Alt+F)
- Cache tous les panels/barres pour concentration maximale
- Seul l'éditeur reste visible
- Réappuyez sur `Alt+F` pour sortir

### Pomodoro Timer
- Extension `pomodoro-timer-focus` installée dans TDAH Base
- Configure des sessions de travail focalisé de 25 minutes
- Breaks automatiques pour éviter la fatigue

---

## 🆘 Aide

- **Walkthrough Getting Started** : `Ctrl+Shift+P` → "Welcome: Open Walkthrough" → "TDAH Profile - Getting Started"
- **Documentation** : [profiles-source/README.md](../profiles-source/README.md)
- **Installation** : [INSTALLATION-GUIDE.md](../INSTALLATION-GUIDE.md)
- **ADR (Architecture Decisions)** : [docs/adr/](./adr/)

---

_Dernière mise à jour : Décembre 2025 - Version 1.2.0_
