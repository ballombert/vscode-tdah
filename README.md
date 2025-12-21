# TDAH-Optimized VS Code Profiles

Configuration professionnelle et minimaliste pour VS Code adaptée aux profils TDAH.

## 🎯 Objectif

Fournir une configuration VS Code optimisée pour :
- **Réduire la charge cognitive** - Interface ultra-épurée, Activity Bar en haut
- **Minimiser les distractions** - Menu compact, onglets limités à 6
- **Améliorer la lisibilité** - Palette Monochrome+, fonts différenciées
- **Faciliter la navigation** - Raccourcis clavier intuitifs (`Alt+F`, `Alt+T`)
- **Synchroniser entre machines** - Settings Sync Microsoft natif

## 🖥️ Interface Minimaliste TDAH (ADR-0006)

```
┌─────────────────────────────────────────────────────────────────────────┐
│ [📁] [🔍] [⚙️] [🔀]  │  🔍 Command Center / Recherche                   │
├─────────────────────────────────────────────────────────────────────────┤
│                                                                         │
│                           ÉDITEUR                                       │
│                      (Espace maximisé)                                  │
│                                                                         │
├─────────────────────────────────────────────────────────────────────────┤
│  Terminal / Panel (toggle: Ctrl+J)                                      │
├─────────────────────────────────────────────────────────────────────────┤
```

**Caractéristiques :**
- **Activity Bar en haut** - Intégrée avec Command Center et recherche
- **Menu compact** - Accessible via `Alt`, invisible par défaut
- **Onglets multiples** - Limité à 6 pour réduire la surcharge cognitive
- **Layout Control désactivé** - Moins de boutons inutiles

## 📋 Contenu

```
.
├── install.ps1                          # Script unifié d'installation (à utiliser)
├── IMPORT-MANUAL.md                     # Guide d'import manuel
├── README.md                            # Ce fichier
├── LICENSE                              # Licence MIT
├── docs/adr/                            # Architecture Decision Records
│   ├── 0000-tdah-config-plan-historical.md
│   ├── 0001-settings-sync-adoption.md
│   ├── 0002-font-differentiation.md
│   ├── 0003-script-consolidation.md
│   ├── 0004-tdah-extensions-strategy.md
│   ├── 0005-extensions-profiles-deepfocus.md
│   └── 0006-minimal-ui-inheritance.md   # Interface minimaliste et héritage
├── tdah-extension/                      # Extension VS Code avec thèmes
│   ├── package.json
│   ├── themes/
│   │   ├── tdah-minimal-color-theme.json
│   │   ├── tdah-twilight-soft-color-theme.json
│   │   └── tdah-twilight-hard-color-theme.json
│   └── tdah-theme-minimal-1.1.0.vsix
├── profiles-source/                     # Profils et configurations
│   ├── TDAH.code-profile               # Profil BASE (UI minimale complète)
│   ├── PowerShell-Core.code-profile    # Extensions PowerShell seulement
│   ├── CSharp-Cake.code-profile        # Extensions C# seulement
│   ├── Helm-K8s.code-profile           # Extensions K8s seulement
│   ├── Jenkins.code-profile            # Extensions Jenkins seulement
│   ├── SQL-Server-Oracle.code-profile  # Extensions SQL seulement
│   ├── config/                          # Settings et keybindings de référence
│   └── extensions/                      # Extensions recommandées par profil
└── tools/                               # Scripts utilitaires
```

## 🚀 Installation Rapide

### Option 1: Installation Complète (Recommandée)

```powershell
# Ouvrir PowerShell dans le répertoire du projet
cd C:\chemin\vers\Profiles

# Installer (crée les profils TDAH et DeepFocus)
./install.ps1

# Ou avec options
./install.ps1 -Force -SkipFont  # Force même si VS Code tourne, ignore la font
```

### Option 2: Actions Individuelles

```powershell
# Voir l'aide complète
./install.ps1 -Action Help

# Afficher l'état des profils
./install.ps1 -Action Status

# Lister les profils sources dans profiles-source/
./install.ps1 -Action ListSources

# Installer les profils dans AppData (prévisualisation)
./install.ps1 -Action InstallProfiles -WhatIf

# Installer la font FiraCode Nerd Font
./install.ps1 -Action InstallFont

# Nettoyer les profils orphelins
./install.ps1 -Action Cleanup -Force

# Vérifier l'intégrité des profils
./install.ps1 -Action Verify
```

## 🏗️ Architecture d'Héritage des Profils (ADR-0006)

Le profil **TDAH.code-profile** est le profil BASE avec l'UI minimaliste complète.
Les profils métiers contiennent UNIQUEMENT leurs extensions et settings spécifiques.

```
TDAH.code-profile (BASE)              → UI minimale + Extensions Core + Keybindings communs
├── PowerShell-Core.code-profile     → +3 extensions PowerShell + settings PS
├── CSharp-Cake.code-profile         → +6 extensions C# + settings C#
├── Helm-K8s.code-profile            → +7 extensions K8s + settings YAML
├── Jenkins.code-profile             → +4 extensions Jenkins + settings Groovy
└── SQL-Server-Oracle.code-profile   → +7 extensions SQL + settings SQL
```

**Avantages :**
- ✅ Un seul endroit pour les settings TDAH (profil BASE)
- ✅ Profils métiers ultra-légers (~30 lignes au lieu de 180)
- ✅ Maintenance simplifiée
- ✅ Extensions spécifiques par domaine uniquement

## 📚 Documentations

### ADR (Architecture Decision Records)

- **[ADR 0000](docs/adr/0000-tdah-config-plan-historical.md)** - Plan de configuration TDAH (historique)
  - Profils : TDAH (quotidien), DeepFocus (concentration)
  - Thèmes : Minimal, Twilight Soft, Twilight Hard
  - Palette Monochrome+ (gris clair + bleu pastel)

- **[ADR 0001](docs/adr/0001-settings-sync-adoption.md)** - Settings Sync Microsoft
  - Adoption de Settings Sync comme principal système de sync
  - Support multi-machines automatique

- **[ADR 0002](docs/adr/0002-font-differentiation.md)** - Différenciation Humain vs Machine
  - Code (humain) : `FiraCode Nerd Font` avec ligatures
  - Terminal/Output/Chat (machine) : `Courier New` classique

- **[ADR 0003](docs/adr/0003-script-consolidation.md)** - Consolidation des scripts
  - Un seul fichier `install.ps1` pour tout
  - Encodage UTF-8 sans BOM garanti

- **[ADR 0004](docs/adr/0004-tdah-extensions-strategy.md)** - Stratégie des Extensions TDAH
  - Extensions universelles TDAH (Pomodoro, Peacock, Todo Tree, etc.)
  - Principes d'ergothérapie numérique

- **[ADR 0005](docs/adr/0005-extensions-profiles-deepfocus.md)** - Extensions et DeepFocus
  - Extensions par profil métier (C#, PowerShell, SQL, etc.)
  - Raccourcis DeepFocus (`Alt+F`) et Theme Switch (`Alt+T`)

- **[ADR 0006](docs/adr/0006-minimal-ui-inheritance.md)** - Interface Minimaliste et Héritage ⭐ NOUVEAU
  - Activity Bar en haut avec Command Center
  - Menu compact (invisible par défaut)
  - Architecture d'héritage des profils
  - Profils métiers allégés (~85% de code en moins)

### Import Manuel

Pour importer manuellement les profils : voir [IMPORT-MANUAL.md](IMPORT-MANUAL.md)

## ⌨️ Raccourcis Clavier

### Git (Schéma `Alt+G`)

| Raccourci | Action |
|-----------|--------|
| `Alt+G C` | Git Commit |
| `Alt+G S` | Git Sync |
| `Alt+G P` | Git Push |
| `Alt+G O` | Git Open Repository |

### TDAH

| Raccourci | Action |
|-----------|--------|
| `Alt+F` | **DeepFocus** - Toggle Zen Mode (concentration maximale) |
| `Alt+T` | Select Theme (Minimal/Twilight Soft/Twilight Hard) |
| `Alt+1` | Focus Terminal |
| `Alt+2` | Focus Editor |
| `Alt+S` | Toggle Status Bar |
| `Alt+A` | Toggle Activity Bar |
| `Ctrl+Shift+Alt+I` | Copilot Chat en nouvelle fenêtre |
| `Alt+,` | Open Settings (JSON) |

### Standards (Préservés)

| Raccourci | Action |
|-----------|--------|
| `Ctrl+B` | Toggle Sidebar |
| `Ctrl+J` | Toggle Terminal/Panel |
| `Ctrl+K Z` | Zen Mode |
| `Ctrl+Shift+P` | Command Palette |

## 🎨 Profils Disponibles

### Default (TDAH)
- **Thème** : TDAH Minimal (Monochrome+)
- **Interface** : Optimisée TDAH (tabs limités à 5, dimUnfocused)
- **Fonts** : FiraCode (code) / Courier New (terminal/chat)
- **Extensions** : Pomodoro, Peacock, Todo Tree, Task Explorer, etc.
- **Usage** : Quotidien, base pour tous les profils

### C#-Cake
- **Base** : Default + extensions .NET
- **Extensions spécifiques** : C# Dev Kit, Cake, NuGet, .NET Test Explorer
- **Usage** : Développement C# et scripts Cake

### PowerShell-Core
- **Base** : Default + extensions PowerShell
- **Extensions spécifiques** : PowerShell, Pester Test, Inline Values
- **Usage** : Scripts et modules PowerShell

### Helm-K8s
- **Base** : Default + extensions Kubernetes/DevOps
- **Extensions spécifiques** : Kubernetes Tools, Docker, YAML, Terraform, Runme
- **Usage** : Infrastructure as Code, Kubernetes, CI/CD

### Jenkins
- **Base** : Default + extensions CI/CD
- **Extensions spécifiques** : Log Highlighter, Jenkins Linter, Groovy Guru, Runme
- **Usage** : Pipelines Jenkins, logs CI/CD

### SQL-Server-Oracle
- **Base** : Default + extensions bases de données
- **Extensions spécifiques** : MSSQL, SQL Projects, Oracle, Rainbow CSV, ERD Editor
- **Usage** : Requêtes SQL, modélisation BDD

### DeepFocus (Mode Concentration)
- **Thème** : TDAH Twilight Soft (focus renforcé)
- **Interface** : TDAH + Copilot inline désactivé
- **Notifications** : Toutes désactivées
- **Font size** : 20px (meilleure lisibilité)
- **Usage** : Sessions de concentration intense

## 🎨 Thèmes

| Thème | Mode | Palette | Usage |
|-------|------|---------|-------|
| TDAH Minimal | Normal | Monochrome+ | Défaut, polyvalent |
| TDAH Twilight Soft | Crépuscule | Soft | Focus doux (DeepFocus) |
| TDAH Twilight Hard | Nuit | Hard | Concentration maximale |

### Palette Monochrome+

```
Code normal     : #D0D0D0 (gris clair)
Keywords        : #89CFF0 (bleu pastel)
Strings         : #B0E0E6 (bleu poudre)
Commentaires    : #606060 (gris moyen)
Erreurs         : #FF6B6B (rouge doux)
```

## 📋 Prérequis

- **VS Code** 1.75+
- **PowerShell** 5.0+ (ou PowerShell Core)
- **FiraCode Nerd Font** (optionnel mais recommandé)

### Installation de FiraCode Nerd Font

Le script `install.ps1` propose l'installation automatique. Sinon :

**Windows (Chocolatey)**
```powershell
choco install nerd-fonts-firacode
```

**Windows (Scoop)**
```powershell
scoop bucket add nerd-fonts
scoop install nerd-fonts/FiraCode-NF
```

**macOS (Homebrew)**
```bash
brew tap homebrew/cask-fonts
brew install --cask font-fira-code-nerd-font
```

**Linux**
```bash
mkdir -p ~/.local/share/fonts
cd ~/.local/share/fonts
curl -fLo FiraCode.zip https://github.com/ryanoasis/nerd-fonts/releases/latest/download/FiraCode.zip
unzip FiraCode.zip && fc-cache -fv
```

## 🔄 Après l'Installation

1. **Activer un profil** : `Ctrl+Shift+P` → "Profiles: Switch Profile" → Sélectionner
2. **Installer l'extension** : L'extension TDAH Minimal Theme s'installe automatiquement
3. **Settings Sync** : `Ctrl+Shift+P` → "Settings Sync: Turn On" → Se connecter Microsoft/GitHub

## 🛠️ Gestion des Profils

### Voir l'état
```powershell
./install.ps1 -Action Status
```

### Vérifier l'intégrité
```powershell
./install.ps1 -Action Verify
```

### Nettoyer les orphelins
```powershell
./install.ps1 -Action Cleanup -Force
```

### Mettre à jour storage.json
```powershell
./install.ps1 -Action UpdateStorage
```

## 📦 Contenu des Profils AppData

Les profils sont stockés dans :
```
$env:APPDATA\Code\User\profiles\
├── tdah/
│   ├── profile.json
│   ├── settings.json
│   └── keybindings.json
├── deepfocus/
│   ├── profile.json
│   ├── settings.json
│   └── keybindings.json
└── ...autres profils...
```

Avec metadata dans :
```
$env:APPDATA\Code\User\globalStorage\storage.json
```

## 🐛 Résolution de Problèmes

### "VS Code is running. Close it or use -Force"
```powershell
# Solution 1: Fermer VS Code et relancer
./install.ps1

# Solution 2: Forcer l'exécution
./install.ps1 -Force
```

### Les settings ne s'appliquent pas
```powershell
# Recharger VS Code
Ctrl+Shift+P → "Developer: Reload Window"

# Vérifier que le profil est actif
./install.ps1 -Action Status
```

### Thème absent
L'extension TDAH Minimal Theme doit d'abord être installée :
```powershell
./install.ps1 -Action InstallTheme
```

### Problème d'encodage UTF-8
```powershell
# Convertir un fichier en UTF-8 sans BOM
./install.ps1 -Action RewriteUTF8 -Path "path/to/file.json"
```

## 🔗 Ressources

- [VS Code Profiles Documentation](https://code.visualstudio.com/docs/editor/profiles)
- [Settings Sync](https://code.visualstudio.com/docs/editor/settings-sync)
- [FiraCode Nerd Font](https://www.nerdfonts.com/)

## 📄 Licence

MIT - Voir [LICENSE](LICENSE)

## 👥 Auteurs

- **Créateur** : TDAH Profiles Team
- **Maintenance** : GitHub Copilot
- **Dernière mise à jour** : Décembre 2025

---

## 📝 Notes

- Les profils sont synchronisés automatiquement via Settings Sync (ADR 0001)
- Les anciens scripts dans `tools/` ont été consolidés dans `install.ps1` (ADR 0003)
- Tous les fichiers JSON utilisent UTF-8 sans BOM pour compatibilité VS Code
- L'encodage est appliqué à tous les fichiers générés

## 🚧 Roadmap

- [x] Profils TDAH et DeepFocus
- [x] Thèmes Minimal, Twilight Soft, Twilight Hard
- [x] Raccourcis clavier optimisés
- [x] Font différenciation (ADR 0002)
- [x] Settings Sync (ADR 0001)
- [x] Script consolidé (ADR 0003)
- [ ] Extension VS Code (package VSIX)
- [ ] Support pour VS Code Insiders et VSCodium
- [ ] Documentation pour macOS/Linux

---

*Conforme aux ADR 0000, 0001, 0002, 0003*
