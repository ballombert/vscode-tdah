# ADR-0004: Stratégie des Extensions TDAH/TSA

**Date:** 2024-12-19  
**Statut:** Accepté  
**Contexte:** Optimisation des profils VS Code pour utilisateurs TDAH/TSA

## Contexte

Les utilisateurs TDAH/TSA ont des besoins spécifiques en matière d'environnement de développement :
- **Réduction de la charge cognitive** : Moins de distractions visuelles
- **Feedback immédiat** : Retour visuel/sonore sur les actions
- **Gestion de l'hyperfocus** : Rappels de pause, limites d'onglets
- **Points d'ancrage** : Repères visuels dans le code
- **Différenciation sensorielle** : Distinction claire entre code humain et output machine

## Décision

### 1. Extensions Universelles TDAH (tous profils)

| Extension | ID | Justification Ergothérapique |
|-----------|---|------------------------------|
| **Pomodoro** | `n3rds-inc.pomodoro-timer-focus` | Gestion de l'hyperfocus, rappels de pause |
| **Peacock** | `johnpapa.vscode-peacock` | Différenciation par couleur des workspaces (mémoire de travail) |
| **Todo Tree** | `gruntfuggly.todo-tree` | Centralisation des TODOs (réduit charge mentale) |
| **Bookmarks** | `alefragnani.bookmarks` | Points de repère cognitifs dans le code |
| **Test Explorer UI** | `hbenl.vscode-test-explorer` | Feedback visuel des tests (réduction anxiété) |
| **Project Manager** | `alefragnani.project-manager` | Switch rapide entre projets (moins de friction) |

### 2. Extensions de Test par Profil

| Profil | Extension | ID |
|--------|-----------|---|
| **C#-Cake** | .NET Core Test Explorer | `formulahendry.dotnet-test-explorer` |
| **PowerShell** | Pester Test Explorer | `pspester.pester-test` |
| **SQL** | Intégré via mssql | - |
| **Helm-K8s** | Intégré dans kubernetes-tools | - |

### 3. Paramètres de Configuration TDAH

#### Différenciation Humain/Machine (Police)
```jsonc
// Éditeur = Code humain → Fira Code (ligatures, moderne)
"editor.fontFamily": "Fira Code",

// Terminal/Chat/Debug = Output machine → Courier New (classique, distinct)
"terminal.integrated.fontFamily": "'Courier New', 'Liberation Mono', Consolas, monospace",
"debug.console.fontFamily": "'Courier New', 'Liberation Mono', Consolas, monospace",
"chat.editor.fontFamily": "'Courier New', 'Liberation Mono', Consolas, monospace",
"scm.inputFontFamily": "'Courier New', 'Liberation Mono', Consolas, monospace",
```

**Justification:** La différenciation visuelle entre ce que l'utilisateur écrit (Fira Code) et ce que la machine produit (Courier New) aide le cerveau TDAH à contextualiser rapidement l'information.

#### Limite d'Onglets Stricte
```jsonc
"workbench.editor.limit.enabled": true,
"workbench.editor.limit.value": 5,
"workbench.editor.limit.excludeDirty": true,
```

**Justification:** Une limite de 5 onglets (au lieu de 8) force la fermeture des fichiers non utilisés, réduisant la surcharge cognitive et l'effet "trop de tabs ouverts".

#### Sticky Scroll pour le Contexte
```jsonc
"editor.stickyScroll.enabled": true,
"editor.stickyScroll.maxLineCount": 3,
```

**Justification:** Le sticky scroll maintient visible la hiérarchie du code (classe/fonction) lors du défilement, aidant le TDAH à garder le contexte.

#### Inline Suggestions avec Contrôle
```jsonc
"editor.inlineSuggest.enabled": true,
"editor.inlineSuggest.showToolbar": "onHover",
```

**Justification:** Les suggestions inline sont utiles mais peuvent être distrayantes. Le mode `onHover` offre un compromis : disponible mais pas intrusif.

## Alternatives Considérées

### Extension Pomodoro
- **`lkytal.pomodoro`** (116K installs, 3.3★) : Plus populaire mais rating faible
- **`n3rds-inc.pomodoro-timer-focus`** (52.7K installs, 4.7★) : ✅ Choisi - meilleur équilibre qualité/popularité
- **`yahya-gilany.vscode-pomodoro`** (22.2K installs, 4.5★) : Bonne alternative

### Limite d'Onglets
- **8 onglets** : Trop permissif pour TDAH sévère
- **5 onglets** : ✅ Choisi - balance entre utilité et restriction
- **3 onglets** : Trop restrictif pour le développement réel

### Police Output Machine
- **Consolas** : Standard Windows, bonne lisibilité
- **Courier New** : ✅ Choisi - plus distinctif visuellement de Fira Code
- **Même police (Fira Code)** : ❌ Rejeté - pas de différenciation cognitive

## Conséquences

### Positives
- Environnement optimisé pour la concentration TDAH
- Différenciation claire entre zones de travail
- Gestion automatique de l'hyperfocus (Pomodoro)
- Tests visuels réduisant l'anxiété de validation
- Charge cognitive réduite (TODOs centralisés, bookmarks)

### Négatives
- Plus d'extensions = temps de démarrage légèrement plus long
- Limite d'onglets peut frustrer lors de gros refactorings
- Courbe d'apprentissage pour les nouvelles extensions

## Références

- [ADR-0002: Font Differentiation](0002-font-differentiation.md)
- [CHADD - ADHD and Work](https://chadd.org/for-adults/workplace-issues/)
- [VS Code Accessibility](https://code.visualstudio.com/docs/editor/accessibility)
- Recommandations ergothérapeutes numériques 2024-2025
