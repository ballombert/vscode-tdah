# ADR 0002: Différenciation visuelle Humain vs Machine

## Statut
Accepté

## Date
2025-12-19

## Contexte
Pour les utilisateurs TDAH, il est important de distinguer visuellement :
- Le code qu'ils écrivent (humain)
- Les outputs/logs/terminal (machine)
- Les réponses de Copilot (IA/machine)

Cette séparation visuelle aide à :
- Réduire la surcharge cognitive
- Identifier rapidement la source de l'information
- Maintenir le focus sur le code propre

## Décision
Utiliser **deux familles de fonts distinctes** :

### Font "Humain" - Code édité
- **Font** : `FiraCode Nerd Font` avec ligatures
- **Usage** : Éditeur de code principal
- **Caractéristiques** : Ligatures pour améliorer la lisibilité (`=>`, `!=`, etc.)

### Font "Machine" - Outputs/IA
- **Font** : `Courier New` ou `Liberation Mono`
- **Usage** : Terminal, Debug Console, Chat Copilot (codeblocks)
- **Caractéristiques** : Font classique "machine à écrire", sans ligatures

## Settings implémentés

```jsonc
{
  // === CODE (humain) - Font moderne avec ligatures ===
  "editor.fontFamily": "'FiraCode Nerd Font', 'Fira Code', Consolas, monospace",
  "editor.fontSize": 18,
  "editor.fontLigatures": true,
  
  // === TERMINAL/OUTPUT (machine) - Font classique ===
  "terminal.integrated.fontFamily": "'Courier New', 'Liberation Mono', monospace",
  "debug.console.fontFamily": "'Courier New', 'Liberation Mono', monospace",
  
  // === COPILOT CHAT (machine pour codeblocks) ===
  "chat.editor.fontFamily": "'Courier New', 'Liberation Mono', monospace",
  "chat.editor.fontSize": 13
}
```

## Limitations VS Code

| Fonctionnalité | Supporté | Alternative |
|----------------|----------|-------------|
| Font différente pour editor vs terminal | ✅ Oui | - |
| Font différente pour chat codeblocks | ✅ Oui | - |
| Font différente user vs AI dans chat | ❌ Non | Couleurs différentes |
| Font pour file explorer | ❌ Non | Utilise font UI système |

## Couleurs complémentaires

Pour renforcer la différenciation là où les fonts ne peuvent pas aider :

```jsonc
{
  // Bulle utilisateur dans le chat - plus visible
  "chat.requestBackground": "#252525",
  "chat.requestBorder": "#89CFF050",
  
  // Output panel - fond légèrement différent
  "outputView.background": "#171717"
}
```

## Prérequis

L'utilisateur doit installer FiraCode Nerd Font :

### Windows (Chocolatey)
```powershell
choco install nerd-fonts-firacode
```

### Windows (Scoop)
```powershell
scoop bucket add nerd-fonts
scoop install nerd-fonts/FiraCode-NF
```

### Manuel
Télécharger depuis : https://www.nerdfonts.com/font-downloads

## Conséquences

### Positives
- ✅ Distinction visuelle claire code vs output
- ✅ Ligatures améliorent la lisibilité du code
- ✅ Réduction de la charge cognitive

### Négatives
- ⚠️ Nécessite installation d'une font externe
- ⚠️ Pas de différenciation font dans le chat user/AI
