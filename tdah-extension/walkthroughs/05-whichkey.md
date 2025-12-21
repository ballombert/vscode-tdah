# Which Key - Menu Hiérarchique

**Which Key** est une extension qui affiche un menu des raccourcis disponibles après avoir appuyé sur `Ctrl+K`.

## Pourquoi c'est utile pour TDAH ?

- **Pas besoin de mémoriser** tous les raccourcis
- **Découverte visuelle** des commandes disponibles
- **Réduit la charge cognitive** : vous voyez les options au lieu de les chercher

## Comment ça marche ?

1. Appuyez sur **Ctrl+K**
2. Attendez **750ms** (3/4 de seconde)
3. Le menu Which Key s'affiche avec les options :
   - `g` - Git (commit, sync, push)
   - `t` - Tasks (run, list)
   - `n` - Navigation (explorer, SCM, debug)
   - `x` - Utility (clear notifications, settings)
   - `z` - Zen Mode
   - `f` - Format Document

## Navigation dans le menu

- Tapez la **lettre** correspondante pour accéder au sous-menu
- Par exemple : `Ctrl+K` → `g` → `c` = Git Commit

## Personnalisation

Le menu est configuré dans `settings.json` sous `whichkey.bindings`. Vous pouvez ajouter vos propres raccourcis !

---

_Essayez maintenant : Ctrl+K puis attendez. Explorez le menu !_
