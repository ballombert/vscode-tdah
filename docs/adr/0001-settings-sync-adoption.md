# ADR 0001: Adoption de Settings Sync Microsoft

## Statut
Accepté

## Date
2025-12-19

## Contexte
Le dépôt Profiles contenait 18 scripts PowerShell pour gérer l'import/export/sync des profils VS Code. Cette complexité rendait la maintenance difficile et les scripts étaient souvent fragiles car ils manipulaient directement les fichiers internes de VS Code (`storage.json`, dossiers de profils).

### Problèmes identifiés
1. **Scripts redondants** - 4 scripts différents pour installer le thème, 3 pour importer les profils
2. **Manipulation fragile** - Écriture directe dans `storage.json` et les dossiers de profils
3. **Maintenance lourde** - Chaque mise à jour VS Code risquait de casser les scripts
4. **Pas de sync native** - Les scripts ne géraient pas la synchronisation entre machines

## Décision
Adopter **Settings Sync de Microsoft** comme méthode principale de synchronisation des profils.

### Implications
- Les fichiers `.code-profile` ne sont plus nécessaires (supprimés)
- La majorité des scripts d'import/export sont supprimés
- L'utilisateur doit avoir un compte Microsoft ou GitHub
- L'import initial se fait manuellement une seule fois

## Conséquences

### Positives
- ✅ Synchronisation native et fiable entre machines
- ✅ Réduction de 18 scripts à 4
- ✅ Plus de manipulation des fichiers internes VS Code
- ✅ Maintenance quasi nulle

### Négatives
- ⚠️ Nécessite un compte Microsoft/GitHub
- ⚠️ Import initial manuel (une seule fois)
- ⚠️ Dépendance aux serveurs Microsoft

## Alternatives considérées

### A. Continuer avec les scripts custom
- Rejeté : trop de maintenance, fragile

### B. Utiliser uniquement des fichiers .code-profile partagés
- Rejeté : pas de sync automatique, import manuel à chaque changement

### C. Settings Sync (choisi)
- Accepté : solution native, fiable, maintenue par Microsoft
