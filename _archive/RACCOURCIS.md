# Fiche Raccourcis Clavier — VS Code TDAH Minimal

**Dernière mise à jour:** Décembre 2025  
**Profils:** Default + C#/Cake + Helm/K8s + SQL + PowerShell + Jenkins

---

## 📋 Commandes Communes (Tous Profils)

### 🔄 Git & Versioning
| Raccourci | Action | Contexte |
|-----------|--------|---------|
| `Ctrl+K Ctrl+C` | Commit changes | Partout |
| `Ctrl+K Ctrl+S` | Sync/Pull latest | Partout |
| `Ctrl+K Ctrl+P` | Push to remote | Partout |
| `Ctrl+G` | Open Git repository | Partout |
| `Ctrl+Shift+G` | Open Source Control panel | Partout |

### 🧭 Navigation & View
| Raccourci | Action | Contexte |
|-----------|--------|---------|
| `Ctrl+Shift+E` | Toggle Explorer (files) | Partout |
| `Ctrl+Shift+D` | Toggle Debug panel | Partout |
| `Ctrl+J` | Toggle Terminal/Panel | Partout |
| `Ctrl+Shift+F` | Find in Files (search all) | Partout |

### 🌙 Focus & Zen Mode
| Raccourci | Action | Contexte |
|-----------|--------|---------|
| `Ctrl+K Z` | Toggle Zen Mode | Partout |
| `Ctrl+K X` | Dismiss all notifications | Partout |
| `Ctrl+K U` | Open Settings JSON | Partout |

---

## 🎯 C# / Cake Build Profile

### 🔨 Build & Compilation
| Raccourci | Action | Contexte |
|-----------|--------|---------|
| `Ctrl+K B` | Build Project | Fichier C# actif |
| `Ctrl+K R` | Run Project | Fichier C# actif |
| `Ctrl+K T` | Run Tests | Fichier C# actif |
| `Ctrl+K D` | Start Debug | Fichier C# actif |
| `Ctrl+K F` | Format Document | Fichier C# actif |

**Héritées (Communes):** Commit, Sync, Push, Navigation

---

## ☸️ Helm / Kubernetes Profile

### 🚀 Deployment & Management
| Raccourci | Action | Contexte |
|-----------|--------|---------|
| `Ctrl+K A` | Apply/Deploy (kubectl apply) | Fichier YAML actif |
| `Ctrl+K V` | View Resources (kubectl get) | Fichier actif |
| `Ctrl+K L` | View Logs (kubectl logs) | Fichier actif |
| `Ctrl+K D` | Deploy Helm chart | Fichier YAML actif |
| `Ctrl+K F` | Format YAML | Fichier YAML actif |

**Héritées (Communes):** Commit, Sync, Push, Navigation

---

## 🗄️ SQL Server / Oracle Profile

### 💾 Query & Database Operations
| Raccourci | Action | Contexte |
|-----------|--------|---------|
| `Ctrl+K E` | Execute Query | Fichier SQL actif |
| `Ctrl+K F` | Format Query | Fichier SQL actif |
| `Ctrl+K D` | Switch Database | Fichier SQL actif |
| `Ctrl+K C` | Clear Results | Fichier SQL actif |

**Héritées (Communes):** Commit, Sync, Push, Navigation

---

## 💻 PowerShell Core Profile

### ⚡ Script Execution
| Raccourci | Action | Contexte |
|-----------|--------|---------|
| `Ctrl+K E` | Execute Script | Fichier PowerShell actif |
| `Ctrl+K N` | New Script File | Fichier PowerShell actif |
| `Ctrl+K S` | Save File | Fichier PowerShell actif |
| `Ctrl+K F` | Format Document | Fichier PowerShell actif |
| `Ctrl+K L` | Toggle Terminal panel | Fichier PowerShell actif |

**Héritées (Communes):** Commit, Sync, Push, Navigation

---

## 🏗️ Jenkins CI/CD Profile

### 🔨 Build & Logs
| Raccourci | Action | Contexte |
|-----------|--------|---------|
| `Ctrl+K J` | Trigger Build | Fichier actif |
| `Ctrl+K L` | View Build Logs | Fichier actif |
| `Ctrl+K A` | Abort Build | Fichier actif |
| `Ctrl+K S` | Check Build Status | Fichier actif |
| `Ctrl+K F` | Format Groovy | Fichier Groovy actif |

**Héritées (Communes):** Commit, Sync, Push, Navigation

---

## 🎨 Paramètres Globaux TDAH

### Thème & Apparence
- **Thème couleur:** TDAH Minimal - Gris/Bleu Pastel
- **Thème icônes:** Minimal
- **Police:** Fira Code, 18pt
- **Fond:** #191919 (gris très sombre)
- **Texte:** #E8E8E8 (gris très clair)
- **Accents:** #89CFF0 (bleu pastel)

### Paramètres Éditeur (Réduction Overstimulation)
- Minimap: **MASQUÉ**
- Breadcrumbs: **MASQUÉ**
- Indent Guides: **MASQUÉ**
- Decorations fichiers: **MASQUÉ**
- Whitespace rendering: **OFF**
- Rulers (lignes verticales): **OFF**
- Notifications: **Permanentes** (click pour fermer)

---

## 📌 Tips pour TDAH

✅ **Zen Mode:** `Ctrl+K Z` quand besoin de focus intense  
✅ **Terminal masqué:** `Ctrl+J` pour toggle (réduire distractions)  
✅ **Notifications anciennes:** `Ctrl+K X` pour nettoyer batch  
✅ **Explorer masqué:** `Ctrl+Shift+E` pour toggle (garder editor focus)  
✅ **Dim unfocused:** Automstique — autres onglets s'assombrissent

---

## 🔧 Personnalisation & Modifications

Pour modifier un raccourci:
1. Ouvrir Command Palette: `Ctrl+Shift+P`
2. Taper: `Preferences: Open Keyboard Shortcuts`
3. Chercher l'action (ex: "Commit")
4. Double-cliquer sur raccourci existant → entrer nouveau
5. **Fichiers de config:** `c:\WORK\Perso\Profiles\config\keybindings-*.json`

---

## 📚 Raccourcis VS Code Défaut Utiles (Non Customisés)

| Raccourci | Action |
|-----------|--------|
| `Ctrl+P` | Quick Open file |
| `Ctrl+Shift+P` | Command Palette |
| `Ctrl+/` | Toggle Comment |
| `Ctrl+D` | Select word |
| `Alt+Up/Down` | Move line up/down |
| `Ctrl+Shift+K` | Delete line |
| `Ctrl+H` | Find & Replace |
| `F2` | Rename symbol |
| `F5` | Start Debug (default) |
| `Ctrl+Shift+B` | Run Build Task (default) |

---

**Profils:** Default | C#/Cake | Helm/K8s | SQL | PowerShell | Jenkins
