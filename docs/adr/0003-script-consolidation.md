# ADR 0003: Consolidation des scripts dans install.ps1

## Statut
Accepté

## Date
2025-12-19

## Contexte
Le dossier `tools/` contenait 7 scripts PowerShell séparés pour diverses tâches de gestion des profils VS Code :

| Script | Fonction |
|--------|----------|
| `install-profiles-appdata.ps1` | Installer les profils dans AppData |
| `update-storage-userDataProfiles.ps1` | Mettre à jour storage.json |
| `dump-userDataProfiles.ps1` | Lister les profils de storage.json |
| `verify-profiles.ps1` | Vérifier l'intégrité des profils |
| `cleanup-profiles.ps1` | Supprimer les profils orphelins |
| `print-storage.ps1` | Afficher les clés de storage.json |
| `rewrite-ascii.ps1` | Convertir les fichiers en UTF-8 |

### Problèmes identifiés
1. **Fragmentation** - 7 scripts à maintenir séparément
2. **Duplication** - Code helper répété (Write-Info, Get-Profiles, etc.)
3. **Découvrabilité** - Difficile de savoir quel script utiliser
4. **Documentation** - Chaque script nécessite sa propre doc

## Décision
Consolider tous les scripts dans un **unique fichier `install.ps1`** avec un système d'actions.

### Architecture
```
install.ps1
├── -Action Install          # Installation complète (défaut)
├── -Action InstallProfiles  # Profils dans AppData
├── -Action InstallTheme     # Extension de thème
├── -Action InstallFont      # FiraCode Nerd Font
├── -Action Status           # État des profils
├── -Action Verify           # Vérification intégrité
├── -Action DumpProfiles     # Liste storage.json
├── -Action Cleanup          # Profils orphelins
├── -Action UpdateStorage    # Sync storage.json
├── -Action RewriteUTF8      # Convertir encodage
├── -Action Build            # Valider thèmes
└── -Action Help             # Aide
```

### Options communes
```powershell
-Product <name>    # Code, Code - Insiders, VSCodium
-WhatIf            # Prévisualise sans appliquer
-Force             # Force même si VS Code tourne
-NoBackup          # Désactive backup automatique
```

## Conséquences

### Positives
- ✅ Un seul fichier à maintenir
- ✅ Code helper partagé (DRY)
- ✅ Interface unifiée et cohérente
- ✅ Documentation centralisée
- ✅ Encodage UTF-8 sans BOM garanti partout

### Négatives
- ⚠️ Fichier plus volumineux (~900 lignes)
- ⚠️ Toutes les fonctions chargées même si non utilisées

## Encodage UTF-8 sans BOM

Tous les fichiers JSON écrits utilisent :
```powershell
[System.IO.File]::WriteAllText($path, $json, [System.Text.UTF8Encoding]::new($false))
```

Ceci évite le BOM (Byte Order Mark) que VS Code n'apprécie pas dans ses fichiers de configuration.

## Migration

Les anciens scripts dans `tools/` peuvent être supprimés après validation :
```powershell
# Équivalences
tools/install-profiles-appdata.ps1  → install.ps1 -Action InstallProfiles
tools/update-storage-*.ps1          → install.ps1 -Action UpdateStorage
tools/dump-userDataProfiles.ps1     → install.ps1 -Action DumpProfiles
tools/verify-profiles.ps1           → install.ps1 -Action Verify
tools/cleanup-profiles.ps1          → install.ps1 -Action Cleanup
tools/rewrite-ascii.ps1             → install.ps1 -Action RewriteUTF8 -Path <file>
```

## Exemples d'utilisation

```powershell
# Installation complète
./install.ps1

# Voir l'état actuel
./install.ps1 -Action Status

# Prévisualiser l'installation des profils
./install.ps1 -Action InstallProfiles -WhatIf

# Nettoyer les profils orphelins
./install.ps1 -Action Cleanup -Force

# Convertir un fichier en UTF-8
./install.ps1 -Action RewriteUTF8 -Path ".\config.json"
```
