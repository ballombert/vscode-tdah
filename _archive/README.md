# Archive des Fichiers Legacy

## 📋 Conteneur

Fichiers obsolètes archivés le 19 décembre 2025.

## 📁 Fichiers Archivés

### Workspaces
- `CSharp-Cake.code-workspace`
- `Default.code-workspace`
- `Helm-K8s.code-workspace`
- `Jenkins.code-workspace`
- `PowerShell-Core.code-workspace`
- `SQL-Server-Oracle.code-workspace`

### Code Profiles
- `CSharp-Cake.code-profile`
- `Default.code-profile`
- `Helm-K8s.code-profile`
- `Jenkins.code-profile`
- `PowerShell-Core.code-profile`
- `SQL-Server-Oracle.code-profile`

### Configuration
- `config/` (dossier)
  - `keybindings-*.json`
  - `settings-*.json`
- `themes/` (dossier - ancien, remplacé par `tdah-extension/themes/`)

### Scripts
- `sync-profiles.ps1` (remplacé par `install.ps1`)

### Documentation
- `RACCOURCIS.md` (couvert par `README.md`)

## 🗑️ Raison de l'Archivage

| Fichier | Raison | Remplacé par |
|---------|--------|--------------|
| `.code-workspace` | Redondants | Profils AppData (ADR 0000) |
| `.code-profile` | Non utilisés | Profils AppData + Settings Sync |
| `config/` | Redondant | Profils AppData + `install.ps1` (ADR 0003) |
| `themes/` (racine) | Ancien | `tdah-extension/themes/` |
| `sync-profiles.ps1` | Consolidé | `install.ps1 -Action` (ADR 0003) |
| `RACCOURCIS.md` | Redondant | `README.md` section Raccourcis |

## 🔄 Restauration

Si vous avez besoin de restaurer ces fichiers:

```powershell
# À partir de la racine du projet
Get-ChildItem _archive/ -Exclude README.md | ForEach-Object { 
  Copy-Item $_.FullName . -Recurse -Force 
}
```

## 📊 Ancien vs Nouveau

### Avant (Complexe)
```
├── *.code-workspace (6 fichiers)
├── *.code-profile (6 fichiers)
├── config/ (6 fichiers)
├── themes/ (3 fichiers)
├── sync-profiles.ps1
├── tools/ (7 scripts)
└── RACCOURCIS.md
```

### Après (Simplifié)
```
├── install.ps1 (1 script unifié)
├── README.md (documentation complète)
├── IMPORT-MANUAL.md
├── docs/adr/ (4 ADR documentant tout)
├── tdah-extension/ (thèmes officiels)
└── _archive/ (tous les legacy)
```

---

*Archivé : 19 décembre 2025*
*Refs: ADR 0000, ADR 0001, ADR 0003*

