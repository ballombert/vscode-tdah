# 📥 Installation et Import des Profils VS Code TDAH

## 🚀 Installation Rapide (Recommandé)

Le script unifié `install.ps1` gère tout automatiquement :

```powershell
# Installation complète (profils + thème + font)
./install.ps1

# Voir l'état actuel
./install.ps1 -Action Status

# Prévisualiser sans appliquer
./install.ps1 -Action InstallProfiles -WhatIf
```

### Actions Disponibles

| Action | Description |
|--------|-------------|
| `Install` | Installation complète (défaut) |
| `InstallProfiles` | Installe TDAH + DeepFocus dans AppData |
| `InstallTheme` | Installe l'extension de thème |
| `InstallFont` | Installe FiraCode Nerd Font |
| `Status` | Affiche l'état des profils |
| `Verify` | Vérifie l'intégrité des profils |
| `Cleanup` | Supprime les profils orphelins |
| `Help` | Affiche l'aide complète |

### Options

```powershell
-Product "Code"        # Code, Code - Insiders, VSCodium
-WhatIf                # Prévisualise sans appliquer
-Force                 # Force même si VS Code tourne
-NoBackup              # Désactive le backup automatique
```

---

## 📥 Import Manuel (Alternative)

Si vous préférez ne pas utiliser le script, vous pouvez importer les profils manuellement.

## Format des Fichiers

Les fichiers `.code-profile` sont au **format d'export VS Code moderne** (v1.75+).
Ils peuvent être importés directement via l'interface graphique.

## 🚀 Procédure d'Import

### Méthode 1: Via la Palette de Commandes

1. Ouvrir VS Code
2. `Ctrl+Shift+P` → Taper **"Profiles: Import Profile"**
3. Sélectionner **"Select File..."**
4. Naviguer vers le fichier `.code-profile` souhaité
5. Cliquer **"Create Profile"**

### Méthode 2: Via le Menu Profils

1. Ouvrir VS Code
2. `Fichier` → `Préférences` → `Profils`
3. Cliquer sur le bouton **"New Profile"** → **"Import Profile..."**
4. Sélectionner le fichier `.code-profile`
5. Valider

### Méthode 3: Via l'icône Engrenage

1. Cliquer sur l'icône ⚙️ en bas de la barre d'activité
2. Sélectionner **"Profiles"** → **"Import Profile..."**
3. Choisir le fichier

## 📁 Profils Disponibles

| Fichier | Description | Usage |
|---------|-------------|-------|
| `TDAH.code-profile` | Optimisé TDAH | Usage quotidien |
| `DeepFocus.code-profile` | Concentration maximale | Sessions intenses |
| `Default.code-profile` | Configuration de base | Référence |
| `PowerShell-Core.code-profile` | Développement PowerShell | Scripts |
| `CSharp-Cake.code-profile` | Développement C#/Cake | .NET |
| `Helm-K8s.code-profile` | Kubernetes/Helm | DevOps |
| `Jenkins.code-profile` | Pipelines Jenkins | CI/CD |
| `SQL-Server-Oracle.code-profile` | Bases de données | SQL |

## 🎨 Thèmes Requis

Avant d'importer les profils TDAH, installer les thèmes :

1. Ouvrir le dossier `tdah-extension` dans VS Code
2. `Ctrl+Shift+P` → **"Developer: Install Extension from Location..."**
3. Ou packager et installer :
   ```powershell
   cd tdah-extension
   npx @vscode/vsce package
   code --install-extension tdah-minimal-theme-1.0.0.vsix
   ```

## ⚠️ Notes Importantes

- **Version minimale** : VS Code 1.75+
- **Encoding** : UTF-8 sans BOM
- Les profils contiennent les **settings**, **keybindings** et **extensions recommandées**
- Les extensions ne sont pas installées automatiquement, seulement marquées comme recommandées

## 🔄 Après l'Import

1. **Activer le profil** : `Ctrl+Shift+P` → "Profiles: Switch Profile" → Sélectionner le profil
2. **Installer les extensions** : Les extensions recommandées apparaîtront dans l'onglet Extensions
3. **Associer aux workspaces** : Le profil sera automatiquement utilisé pour les dossiers ouverts

## 🛠️ Résolution de Problèmes

### "Invalid profile format"
- Vérifier que le fichier est encodé en UTF-8 (sans BOM)
- Vérifier la structure JSON (pas d'erreurs de syntaxe)

### Les settings ne s'appliquent pas
- Vérifier que le profil est bien activé (visible dans la barre de titre)
- Recharger VS Code : `Ctrl+Shift+P` → "Developer: Reload Window"

### Le thème n'apparaît pas
- Installer l'extension TDAH Minimal Theme d'abord
- Vérifier dans Extensions que le thème est activé

---

*Dernière mise à jour : Décembre 2025*
