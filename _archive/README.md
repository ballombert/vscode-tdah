# Archive des Workspaces

## 📋 Conteneur

Fichiers `.code-workspace` du commit initial archivés le 19 décembre 2025.

## 📁 Fichiers

- `CSharp-Cake.code-workspace`
- `Default.code-workspace`
- `Helm-K8s.code-workspace`
- `Jenkins.code-workspace`
- `PowerShell-Core.code-workspace`
- `SQL-Server-Oracle.code-workspace`

## 🗑️ Raison de l'archivage

Ces fichiers `.code-workspace` ont été archivés car:

1. **Redondants** - Les profils TDAH/DeepFocus dans AppData les remplacent (ADR 0000)
2. **Obsolètes** - Settings Sync Microsoft est la méthode primaire (ADR 0001)
3. **Maintenance réduite** - Un seul `install.ps1` gère tout (ADR 0003)

## 🔄 Restauration

Si vous avez besoin de restaurer ces fichiers:

```powershell
# À partir de la racine du projet
Get-ChildItem _archive/*.code-workspace | ForEach-Object { Copy-Item $_.FullName . }
```

---

*Archivé : 19 décembre 2025*
