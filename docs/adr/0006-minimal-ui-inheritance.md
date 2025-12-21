# ADR-0006: Interface Minimaliste et Héritage des Profils

**Date:** 2024-12-19  
**Statut:** Accepté  
**Contexte:** Simplification de l'interface TDAH et architecture d'héritage des profils

## Contexte

L'analyse des profils existants révélait plusieurs problèmes :
1. **Duplication massive** - Chaque profil métier dupliquait 100+ lignes de settings identiques
2. **Interface trop verbeuse** - Activity bar à gauche, menu visible, prenant de l'espace
3. **Maintenance difficile** - Modifier un setting commun nécessitait 6 modifications

## Décision

### 1. Interface Ultra-Minimaliste (TDAH Minimal UI)

Le profil TDAH de base définit une interface épurée avec :

| Élément | Configuration | Justification TDAH |
|---------|---------------|-------------------|
| **Activity Bar** | `location: "top"` | Libère l'espace latéral, intègre avec la recherche |
| **Menu** | `menuBarVisibility: "compact"` | Réduit au minimum, accessible via `Alt` |
| **Onglets** | `showTabs: "multiple"`, limité à 6 | Vue multi-fichiers, limite cognitive |
| **Layout Control** | `enabled: false` | Supprime les boutons de layout inutiles |
| **Command Center** | `enabled: true` | Recherche intégrée en haut |
| **Title Bar** | `custom`, `compact` | Cohérence visuelle, économie d'espace |

### 2. Settings de l'Interface

```json
{
  "// === Layout: Activity Bar en haut avec recherche intégrée ===": "",
  "workbench.activityBar.location": "top",
  "workbench.layoutControl.enabled": false,
  
  "// === Menu: Réduit au minimum (toggle avec Alt) ===": "",
  "window.menuBarVisibility": "compact",
  "window.titleBarStyle": "custom",
  "window.commandCenter": true,
  "window.customTitleBarVisibility": "auto",
  
  "// === Onglets: Multiples, compacts, limités ===": "",
  "workbench.editor.showTabs": "multiple",
  "workbench.editor.tabSizing": "shrink",
  "workbench.editor.tabSizingFixedMinWidth": 80,
  "workbench.editor.tabSizingFixedMaxWidth": 160,
  "workbench.editor.limit.enabled": true,
  "workbench.editor.limit.value": 6
}
```

### 3. Architecture d'Héritage des Profils

**Avant (duplication):**
```
TDAH.code-profile         → 180 settings + keybindings
PowerShell-Core.code-profile → 180 settings (dupliqués) + keybindings spécifiques
CSharp-Cake.code-profile     → 180 settings (dupliqués) + keybindings spécifiques
...
```

**Après (héritage):**
```
TDAH.code-profile (BASE)
├── 180 settings TDAH complets
├── Extensions TDAH Core communes
└── Keybindings communs (git, zen mode, navigation)

PowerShell-Core.code-profile
├── Extensions PowerShell seulement (3)
├── Settings PowerShell seulement (~5)
└── Keybindings PowerShell seulement (3)

CSharp-Cake.code-profile
├── Extensions C#/Cake seulement (6)
├── Settings C#/Cake seulement (~5)
└── Keybindings C#/Cake seulement (5)
```

### 4. Structure des Profils Métiers

Chaque profil métier contient maintenant UNIQUEMENT :

| Section | Contenu | Exemple |
|---------|---------|---------|
| **extensions** | Extensions spécifiques au métier | `ms-vscode.powershell` |
| **settings** | Settings spécifiques au langage | `[powershell]`, `powershell.*` |
| **keybindings** | Raccourcis spécifiques | `ctrl+k e` → execute-script |

### 5. Extensions Core TDAH (profil base uniquement)

Ces extensions restent dans le profil TDAH de base :
- `n3rds-inc.pomodoro-timer-focus` - Gestion hyperfocus
- `johnpapa.vscode-peacock` - Différenciation workspaces
- `gruntfuggly.todo-tree` - TODOs centralisés
- `alefragnani.bookmarks` - Points de repère
- `alefragnani.project-manager` - Switch projets rapide
- `spmeesseman.vscode-taskexplorer` - Vue tasks visuelle
- `seunlanlege.action-buttons` - Boutons status bar
- `usernamehw.errorlens` - Feedback erreurs inline
- `eamodio.gitlens` - Git amélioré
- `hbenl.vscode-test-explorer` - Tests
- `esbenp.prettier-vscode` - Formatage

## Conséquences

### Positives
- **Réduction de ~85% du code** dans les profils métiers
- **Maintenance simplifiée** - Un seul endroit pour les settings communs
- **Interface plus épurée** - Plus d'espace pour le code
- **Activity bar en haut** - Cohérence avec Command Center et recherche
- **Limite d'onglets** - Réduit la surcharge cognitive TDAH

### Négatives
- **Dépendance au profil base** - Les profils métiers nécessitent le profil TDAH
- **Moins de personnalisation par profil** - Settings communs non modifiables par profil

### Risques Mitigés
- Si l'utilisateur supprime des settings du profil base, les profils métiers héritent des valeurs VS Code par défaut (acceptable)

## Fichiers Modifiés

- `profiles-source/config/settings-default.json` - Settings de référence
- `profiles-source/TDAH.code-profile` - Profil base avec UI minimale
- `profiles-source/PowerShell-Core.code-profile` - Simplifié
- `profiles-source/CSharp-Cake.code-profile` - Simplifié
- `profiles-source/Helm-K8s.code-profile` - Simplifié
- `profiles-source/Jenkins.code-profile` - Simplifié
- `profiles-source/SQL-Server-Oracle.code-profile` - Simplifié

## Références

- [ADR-0003: Script Consolidation](0003-script-consolidation.md)
- [ADR-0005: Extensions et Configuration par Profil](0005-extensions-profiles-deepfocus.md)
