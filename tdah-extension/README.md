# TDAH Minimal - Gris/Bleu Pastel

Un thème minimaliste sombre (gris/bleu pastel) pensé pour réduire la charge visuelle et améliorer la lisibilité.

## Installation

- Depuis un fichier VSIX:
  1. `code --install-extension "../tdah-theme-minimal-<version>.vsix"`
  2. Relancer la fenêtre: `Ctrl+K, Ctrl+R`
  3. Sélectionner le thème: `Ctrl+K, Ctrl+T` → "TDAH Minimal - Gris/Bleu Pastel"

## Utilisation rapide (scripts fournis)

- Appliquer le thème dans les settings utilisateur:
  - `powershell -ExecutionPolicy Bypass -File ..\apply-theme.ps1`
- Bump + pack + install automatiquement:
  - `powershell -ExecutionPolicy Bypass -File ..\bump-and-release.ps1 -Part patch`  
    (disponible: `minor`, `major`)

## Développement

- Structure:
  - `package.json`: manifest de l'extension
  - `themes/tdah-minimal-color-theme.json`: couleurs + tokenColors
- Emballage local:
  - `npx @vscode/vsce package` (nécessite Node.js)
- Publication Marketplace (optionnel):
  - Configurer un publisher et utiliser `vsce publish`

## Licence

MIT
