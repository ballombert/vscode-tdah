# Correction Orthographique FR+EN

Le profile Default active la **correction orthographique bilingue** pour coder en anglais tout en documentant en français.

## Configuration

```json
{
  "cSpell.language": "en,fr"
}
```

## Extensions Requises

- **Code Spell Checker** : Base anglaise
- **French - Code Spell Checker** : Dictionnaire français

Installez-les via :

```powershell
code --install-extension streetsidesoftware.code-spell-checker
code --install-extension streetsidesoftware.code-spell-checker-french
```

## Dictionnaires Techniques Pré-Configurés

Le profile Default inclut déjà les termes techniques courants :

### Base VS Code
`vscode`, `keybinding`, `intellisense`, `markdown`

### DevOps
`kubectl`, `helm`, `namespace`, `deployment`, `jenkinsfile`, `dockerfile`

### CSharp
`dotnet`, `nuget`, `omnisharp`, `csharp`, `linq`, `async`

### PowerShell
`pester`, `cmdlet`, `param`, `pwsh`, `runspace`

### SQL
`sqlserver`, `oracle`, `varchar`, `datetime`, `mssql`, `plsql`

## Comment ça marche ?

Les fautes sont **soulignées** en temps réel :

- **EN** : "This is a speling mistake" ❌
- **FR** : "Ceci est une faute d'ortogrfe" ❌

## Ajouter des Mots

Clic droit sur un mot souligné → "Add to Dictionary" → choisir workspace ou user.

---

_Avec FR+EN activé, vous pouvez mélanger les langues dans vos commentaires sans faux positifs !_
