# Boutons Status Bar

3 boutons personnalisés sont ajoutés **à droite** de la status bar pour un accès rapide aux fonctionnalités clés.

## 📋 Shortcuts

**Action** : Ouvre l'aide-mémoire des raccourcis (Cheatsheet)

**Utilité** : Consultez rapidement tous les raccourcis sans quitter votre flux de travail.

Le Cheatsheet contient :
- Raccourcis TDAH Base (18)
- Raccourcis DevOps (9)
- Raccourcis CSharp (5)
- Raccourcis PowerShell (4)
- Raccourcis SQL (4)

## 🎯 Focus

**Action** : Toggle Zen Mode

**Équivalent** : `Alt+F`

**Utilité** : Activer/Désactiver le mode concentration en un clic.

Parfait quand vous avez besoin de passer rapidement en mode hyperfocus.

## 👤 Profile

**Action** : Ouvre le menu des profiles

**Équivalent** : Clic sur l'icône profile (coin bas gauche)

**Utilité** : Switcher rapidement entre Default, DevOps, CSharp, PowerShell, SQL.

## Extension Requise

Les boutons sont fournis par **Action Buttons** :

```powershell
code --install-extension seunlanlege.action-buttons
```

## Configuration

Les boutons sont configurés dans `settings.json` :

```json
{
  "actionButtons": {
    "commands": [
      { "name": "📋 Shortcuts", "command": "markdown.showPreview", ... },
      { "name": "🎯 Focus", "command": "workbench.action.toggleZenMode", ... },
      { "name": "👤 Profile", "command": "workbench.actions.showProfileMenu", ... }
    ]
  }
}
```

---

_Vous pouvez personnaliser les boutons (couleurs, icônes, commandes) selon vos besoins !_
