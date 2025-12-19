# Plan de Configuration TDAH - VS Code

**Date**: 19 décembre 2025  
**Version**: 1.0  
**Statut**: ✅ COMPLÉTÉ

---

## 📋 Résumé des décisions

### Profils créés

| Profil | Usage | Fichier |
|--------|-------|---------|
| **TDAH** | Usage quotidien (défaut) | `TDAH.code-profile` |
| **DeepFocus** | Concentration maximale | `DeepFocus.code-profile` |

### Thèmes créés

| Thème | Mode | Fichier |
|-------|------|---------|
| TDAH Minimal | None (normal) | `tdah-minimal-color-theme.json` |
| TDAH Twilight Soft | Focus doux | `tdah-twilight-soft-color-theme.json` |
| TDAH Twilight Hard | Focus maximal | `tdah-twilight-hard-color-theme.json` |

---

## 🎨 Palette de code choisie : Monochrome+

| Élément | Couleur | Hex |
|---------|---------|-----|
| Code normal | Gris clair | `#D0D0D0` |
| Mots-clés | Bleu pastel | `#89CFF0` |
| Strings | Bleu poudre | `#B0E0E6` |
| Commentaires | Gris moyen | `#606060` |
| Erreurs | Rouge doux | `#FF6B6B` |
| Nombres | Gris clair | `#D0D0D0` |
| Variables | Gris clair | `#D0D0D0` |
| Fonctions | Gris clair | `#D0D0D0` |

**Principe** : Seuls les mots-clés structurants (keywords, strings) ont une couleur distincte.

---

## 🌙 Modes Twilight

### Mode None (défaut)
- Palette Monochrome+ standard
- Highlight ligne subtil (`#252525`)
- Pas de dimming

### Mode Soft
- Palette Monochrome+ standard
- Highlight ligne renforcé (`#2A2A2A` + bordure `#89CFF050`)
- `editor.renderLineHighlight: "all"`
- Dimming fenêtres non-focus: 60%

### Mode Hard
- Tout le code en gris très atténué (`#505050`)
- Seule la ligne courante garde les couleurs
- Highlight ligne très visible (`#303030` + bordure `#89CFF080`)
- Dimming fenêtres non-focus: 75%

**Switch** : `Alt+T` → ouvre sélecteur de thème

---

## ⌨️ Raccourcis clavier

### Nouveaux raccourcis Git (schéma `Alt+G`)

| Action | Raccourci | Commande |
|--------|-----------|----------|
| Git Commit | `Alt+G C` | `git.commit` |
| Git Sync | `Alt+G S` | `git.sync` |
| Git Push | `Alt+G P` | `git.push` |
| Git Open Repo | `Alt+G O` | `git.openRepository` |

### Nouveaux raccourcis TDAH

| Action | Raccourci | Commande |
|--------|-----------|----------|
| Toggle Status Bar | `Alt+S` | `workbench.action.toggleStatusbarVisibility` |
| Toggle Activity Bar | `Alt+A` | `workbench.action.toggleActivityBarVisibility` |
| Switch Twilight | `Alt+T` | `workbench.action.selectTheme` |
| Copilot Chat (nouvelle fenêtre) | `Ctrl+Shift+Alt+I` | `workbench.action.chat.openInNewWindow` |
| Open Settings JSON | `Alt+,` | `workbench.action.openSettingsJson` |

### Raccourcis standards préservés

| Raccourci | Commande | Status |
|-----------|----------|--------|
| `Ctrl+K Ctrl+C` | Commenter ligne | ✅ Préservé |
| `Ctrl+K Ctrl+U` | Décommenter ligne | ✅ Préservé |
| `Ctrl+K Ctrl+S` | Ouvrir keybindings | ✅ Préservé |
| `Ctrl+G` | Go to Line | ✅ Préservé |
| `Ctrl+B` | Toggle Sidebar | ✅ Standard |
| `Ctrl+J` | Toggle Panel/Terminal | ✅ Standard |
| `Ctrl+K Z` | Mode Zen | ✅ Préservé |
| `Ctrl+K X` | Fermer notifications | ✅ Préservé |
| `Ctrl+Shift+I` | Copilot Chat | ✅ Standard |

---

## 🖥️ Configuration interface (Profil TDAH)

| Setting | Valeur | Raison |
|---------|--------|--------|
| Activity Bar | **Cachée** | Moins de distraction |
| Status Bar | **Cachée** | Focus sur le code |
| Sidebar | Visible via `Ctrl+B` | Accessible au besoin |
| Terminal | Caché via `Ctrl+J` | Accessible au besoin |
| Onglets | **Désactivés** | Un seul fichier visible |
| Breadcrumbs | Désactivés | Interface épurée |
| Minimap | Désactivée | Moins de stimuli |
| Notifications | Erreurs/Infos gardées | `Ctrl+K X` pour fermer |

---

## 🖥️ Configuration interface (Profil DeepFocus)

Tout ce qui précède, plus :

| Setting | Valeur | Raison |
|---------|--------|--------|
| Copilot inline | **Désactivé** | Zéro interruption |
| Notifications | **Toutes désactivées** | Concentration totale |
| Police | 20px | Meilleure lisibilité |
| Thème par défaut | TDAH Twilight Soft | Focus renforcé |

---

## 🎨 Copilot Chat - Couleurs

| Élément | Couleur | Hex |
|---------|---------|-----|
| Fond panneau Chat | Gris légèrement clair | `#1E1E1E` |
| Fond messages utilisateur | Légèrement plus sombre | `#1A1A1A` |
| Fond messages Copilot | Standard | `#1E1E1E` |
| Bordure | Bleu pastel subtil | `#89CFF030` |

---

## 📁 Fichiers modifiés

| Fichier | Action | Statut |
|---------|--------|--------|
| `Default.code-profile` | Conservé (ancien) | ✅ |
| `TDAH.code-profile` | **Créé** | ✅ |
| `DeepFocus.code-profile` | **Créé** | ✅ |
| `config/settings-default.json` | Conservé (ancien) | ✅ |
| `config/settings-tdah.json` | **Créé** | ✅ |
| `config/settings-deepfocus.json` | **Créé** | ✅ |
| `config/keybindings-common.json` | **Modifié** (conflits corrigés) | ✅ |
| `config/keybindings-tdah.json` | **Créé** | ✅ |
| `themes/tdah-minimal-color-theme.json` | **Modifié** (Monochrome+) | ✅ |
| `themes/tdah-twilight-soft-color-theme.json` | **Créé** | ✅ |
| `themes/tdah-twilight-hard-color-theme.json` | **Créé** | ✅ |
| `tdah-extension/themes/*` | **Mis à jour** | ✅ |
| `tdah-extension/package.json` | **Modifié** (nouveaux thèmes) | ✅ |

---

## 🔧 Encodage

Tous les fichiers JSON convertis de **BOM (UTF-8 with BOM)** vers **UTF-8 sans BOM**.

---

## 📝 Notes

- Les raccourcis utilisent `Alt+` pour éviter tout conflit avec les standards VS Code
- Le switch Twilight (`Alt+T`) ouvre le sélecteur de thème VS Code pour choisir entre les 3 variantes
- Copilot Chat peut être détaché en fenêtre séparée avec `Ctrl+Shift+Alt+I`
- Le profil TDAH est conçu pour être utilisable sur n'importe quel poste VS Code

---

*Document généré automatiquement - GitHub Copilot*
