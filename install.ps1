#!/usr/bin/env pwsh
<#
.SYNOPSIS
    Script unifié d'installation et gestion des profils TDAH pour VS Code.
    Compatible Windows, macOS, et Linux.

.DESCRIPTION
    Ce script consolidé remplace tous les scripts du dossier tools/ et offre:
    
    INSTALLATION:
    - Install        : Installation complète (profils + thèmes + fonts)
    - InstallProfiles: Installe les profils TDAH/DeepFocus dans AppData
    - InstallTheme   : Installe l'extension de thème TDAH
    - InstallFont    : Installe FiraCode Nerd Font
    
    DIAGNOSTIC:
    - Status         : Affiche l'état des profils et de la configuration
    - Verify         : Vérifie l'intégrité des profils
    - DumpProfiles   : Liste les profils enregistrés dans storage.json
    
    MAINTENANCE:
    - Cleanup        : Supprime les profils orphelins
    - UpdateStorage  : Met à jour storage.json depuis les dossiers profiles/
    - RewriteUTF8    : Convertit un fichier en UTF-8 sans BOM
    
    BUILD:
    - Build          : Valide les thèmes et génère les .code-profile

.PARAMETER Action
    Action à exécuter (voir Description pour la liste complète).

.PARAMETER Product
    Produit VS Code cible: 'Code', 'Code - Insiders', 'VSCodium'. Auto-détecté si non spécifié.

.PARAMETER WhatIf
    Prévisualise les changements sans les appliquer.

.PARAMETER Force
    Force l'exécution même si VS Code est en cours d'exécution.

.PARAMETER Path
    Chemin de fichier (utilisé par RewriteUTF8).

.EXAMPLE
    ./install.ps1
    # Installation complète (défaut)

.EXAMPLE
    ./install.ps1 -Action Status
    # Affiche l'état des profils

.EXAMPLE
    ./install.ps1 -Action InstallProfiles -WhatIf
    # Prévisualise l'installation des profils sans les appliquer

.EXAMPLE
    ./install.ps1 -Action Cleanup -Force
    # Supprime les profils orphelins même si VS Code tourne

.EXAMPLE
    ./install.ps1 -Action RewriteUTF8 -Path ".\config.json"
    # Convertit un fichier en UTF-8 sans BOM
#>

[CmdletBinding()]
param(
    [ValidateSet(
        'Install', 'InstallProfiles', 'InstallTheme', 'InstallFont',
        'Status', 'Verify', 'DumpProfiles',
        'Cleanup', 'UpdateStorage', 'RewriteUTF8',
        'Build', 'Uninstall', 'Help'
    )]
    [string]$Action = 'Install',
    
    [ValidateSet('Code', 'Code - Insiders', 'VSCodium', '')]
    [string]$Product = '',
    
    [switch]$WhatIf,
    [switch]$Force,
    [switch]$NoBackup,
    [switch]$SkipFont,
    [switch]$Replace,
    
    [string]$Path
)

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest
$ScriptRoot = $PSScriptRoot

# ============================================================================
# HELPER FUNCTIONS
# ============================================================================

function Write-Step {
    param([string]$Message, [string]$Status = 'INFO')
    $color = switch ($Status) {
        'INFO'    { 'Cyan' }
        'SUCCESS' { 'Green' }
        'WARNING' { 'Yellow' }
        'ERROR'   { 'Red' }
        default   { 'White' }
    }
    $symbol = switch ($Status) {
        'INFO'    { '→' }
        'SUCCESS' { '✓' }
        'WARNING' { '!' }
        'ERROR'   { '✗' }
        default   { '•' }
    }
    Write-Host "[$symbol] " -ForegroundColor $color -NoNewline
    Write-Host $Message
}

function Write-JsonFile {
    param([string]$FilePath, [object]$Content)
    $json = $Content | ConvertTo-Json -Depth 100
    if ($script:WhatIf) {
        Write-Step "[WhatIf] Would write to: $FilePath"
        return
    }
    # UTF-8 WITHOUT BOM (VS Code requirement)
    [System.IO.File]::WriteAllText($FilePath, $json, [System.Text.UTF8Encoding]::new($false))
}

function Get-OSPlatform {
    if ($IsWindows -or $env:OS -eq 'Windows_NT') { return 'Windows' }
    if ($IsMacOS) { return 'macOS' }
    if ($IsLinux) { return 'Linux' }
    return 'Windows'
}

function Get-VSCodeUserRoot {
    param([string]$ProductName = 'Code')
    $platform = Get-OSPlatform
    switch ($platform) {
        'Windows' { return Join-Path $env:APPDATA (Join-Path $ProductName 'User') }
        'macOS'   { return Join-Path $env:HOME "Library/Application Support/$ProductName/User" }
        'Linux'   { return Join-Path $env:HOME ".config/$ProductName/User" }
    }
}

function Get-VSCodeCommand {
    param([string]$ProductName)
    $commands = @{
        'Code'            = @('code', 'code.cmd')
        'Code - Insiders' = @('code-insiders', 'code-insiders.cmd')
        'VSCodium'        = @('codium', 'codium.cmd')
    }
    foreach ($cmd in $commands[$ProductName]) {
        if (Get-Command $cmd -ErrorAction SilentlyContinue) { return $cmd }
    }
    return $null
}

function Find-VSCodeProduct {
    foreach ($product in @('Code', 'Code - Insiders', 'VSCodium')) {
        if (Get-VSCodeCommand -ProductName $product) { return $product }
    }
    return $null
}

function Test-VSCodeRunning {
    param([string]$ProductName = 'Code')
    $procName = if ($ProductName -eq 'Code - Insiders') { 'Code - Insiders' } else { 'Code' }
    try {
        return @(Get-Process -Name $procName -ErrorAction SilentlyContinue).Count -gt 0
    } catch { return $false }
}

function Assert-VSCodeClosed {
    param([string]$ProductName)
    if ((Test-VSCodeRunning -ProductName $ProductName) -and -not $script:Force) {
        Write-Step "$ProductName est en cours d'exécution. Fermez VS Code ou utilisez -Force." -Status 'ERROR'
        exit 2
    }
}

# ============================================================================
# PROFILE CONTENT DEFINITIONS (ADR 0000 + 0002)
# ============================================================================

function Get-TDAHSettings {
    return @{
        # === FONT DIFFERENTIATION (ADR 0002) ===
        "editor.fontFamily" = "'FiraCode Nerd Font', 'Fira Code', Consolas, monospace"
        "editor.fontSize" = 18
        "editor.fontWeight" = "500"
        "editor.fontLigatures" = $true
        "editor.lineHeight" = 1.5
        "editor.letterSpacing" = 0.5
        
        "terminal.integrated.fontFamily" = "'Courier New', 'Liberation Mono', monospace"
        "terminal.integrated.fontSize" = 14
        "debug.console.fontFamily" = "'Courier New', 'Liberation Mono', monospace"
        "debug.console.fontSize" = 13
        "chat.editor.fontFamily" = "'Courier New', 'Liberation Mono', monospace"
        "chat.editor.fontSize" = 13
        
        # === INTERFACE TDAH (ADR 0000) ===
        "workbench.colorTheme" = "TDAH Minimal"
        "workbench.iconTheme" = "Minimal"
        "workbench.activityBar.visible" = $false
        "workbench.statusBar.visible" = $false
        "workbench.editor.showTabs" = "none"
        "breadcrumbs.enabled" = $false
        "editor.minimap.enabled" = $false
        "editor.renderIndentGuides" = $false
        "editor.hideCursorInOverviewRuler" = $true
        "editor.rulers" = @()
        "editor.renderWhitespace" = "none"
        "editor.scrollBeyondLastLine" = $false
        "editor.smoothScrolling" = $true
        "editor.cursorBlinking" = "blink"
        "editor.cursorStyle" = "line"
        "editor.cursorWidth" = 2
        
        "editor.inlineSuggest.enabled" = $true
        "editor.suggest.preview" = $false
        "editor.suggest.showWords" = $false
        
        "editor.wordWrap" = "on"
        "editor.wordWrapColumn" = 100
        "editor.formatOnPaste" = $true
        "editor.formatOnSave" = $true
        "editor.codeActionsOnSave" = @{
            "source.fixAll" = "explicit"
            "source.organizeImports" = "explicit"
        }
        
        "workbench.panel.defaultLocation" = "bottom"
        "workbench.sideBar.location" = "left"
        "workbench.editor.enablePreview" = $false
        "workbench.editor.enablePreviewFromQuickOpen" = $false
        "workbench.startupEditor" = "none"
        "workbench.commandPalette.history" = 30
        "workbench.commandPalette.preserveInput" = $true
        
        "workbench.colorCustomizations" = @{
            "editorCursor.foreground" = "#89CFF0"
            "editorCursor.background" = "#191919"
            "editor.background" = "#191919"
            "editor.foreground" = "#D0D0D0"
            "editor.lineHighlightBackground" = "#252525"
            "editorBracketMatch.border" = "#89CFF0"
            "chat.requestBackground" = "#252525"
            "chat.requestBorder" = "#89CFF050"
            "outputView.background" = "#171717"
        }
        
        "extensions.ignoreRecommendations" = $true
    }
}

function Get-TDAHKeybindings {
    return @(
        @{ key = "alt+g c"; command = "git.commit"; when = "scmProvider == git" }
        @{ key = "alt+g s"; command = "git.sync"; when = "scmProvider == git" }
        @{ key = "alt+g p"; command = "git.push"; when = "scmProvider == git" }
        @{ key = "alt+g o"; command = "git.openRepository" }
        @{ key = "alt+s"; command = "workbench.action.toggleStatusbarVisibility" }
        @{ key = "alt+a"; command = "workbench.action.toggleActivityBarVisibility" }
        @{ key = "alt+t"; command = "workbench.action.selectTheme" }
        @{ key = "ctrl+shift+alt+i"; command = "workbench.action.chat.openInNewWindow" }
        @{ key = "alt+oem_comma"; command = "workbench.action.openSettingsJson" }
        @{ key = "ctrl+k z"; command = "workbench.action.toggleZenMode" }
        @{ key = "ctrl+k x"; command = "notifications.clearAll" }
        @{ key = "ctrl+j"; command = "workbench.action.togglePanel" }
    )
}

function Get-DeepFocusSettings {
    $settings = Get-TDAHSettings
    $settings["workbench.colorTheme"] = "TDAH Twilight Soft"
    $settings["editor.fontSize"] = 20
    $settings["editor.inlineSuggest.enabled"] = $false
    $settings["editor.hover.enabled"] = $false
    $settings["notifications.doNotDisturbMode"] = $true
    return $settings
}

# ============================================================================
# ACTION: INSTALL PROFILES (to AppData)
# ============================================================================

function Invoke-InstallProfiles {
    param([string]$ProductName)
    
    Write-Host ""
    Write-Host "╔════════════════════════════════════════════════════════════════╗" -ForegroundColor Magenta
    Write-Host "║              Installation des profils TDAH                      ║" -ForegroundColor Magenta
    Write-Host "╚════════════════════════════════════════════════════════════════╝" -ForegroundColor Magenta
    Write-Host ""
    
    $userRoot = Get-VSCodeUserRoot -ProductName $ProductName
    $profilesRoot = Join-Path $userRoot 'profiles'
    $storagePath = Join-Path (Join-Path $userRoot 'globalStorage') 'storage.json'
    $backupRoot = Join-Path $userRoot ('backup-' + (Get-Date -Format 'yyyyMMdd-HHmmss'))
    
    Write-Step "Target: $userRoot"
    
    Assert-VSCodeClosed -ProductName $ProductName
    
    if (-not (Test-Path $userRoot)) {
        Write-Step "Dossier User non trouvé: $userRoot" -Status 'ERROR'
        exit 1
    }
    
    # Backup
    if (-not $script:NoBackup -and -not $script:WhatIf) {
        Write-Step "Création du backup dans: $backupRoot"
        New-Item -ItemType Directory -Path $backupRoot -Force | Out-Null
        if (Test-Path $storagePath) {
            Copy-Item -Path $storagePath -Destination (Join-Path $backupRoot 'storage.json') -Force
        }
        if (Test-Path $profilesRoot) {
            Copy-Item -Path $profilesRoot -Destination (Join-Path $backupRoot 'profiles') -Recurse -Force
        }
        Write-Step "Backup créé" -Status 'SUCCESS'
    }
    
    # Rename existing profiles with "(old)"
    Write-Step "Renommage des profils existants..."
    if (Test-Path $profilesRoot) {
        Get-ChildItem -Path $profilesRoot -Directory -ErrorAction SilentlyContinue | ForEach-Object {
            $profileJsonPath = Join-Path $_.FullName 'profile.json'
            if (Test-Path $profileJsonPath) {
                try {
                    $meta = Get-Content -Raw -Path $profileJsonPath | ConvertFrom-Json
                    if ($meta.name -and $meta.name -notmatch '\(old\)$') {
                        $newName = "$($meta.name) (old)"
                        $meta.name = $newName
                        if (-not $script:WhatIf) {
                            Write-JsonFile -FilePath $profileJsonPath -Content $meta
                        }
                        Write-Step "  Renommé: $($_.Name) -> '$newName'" -Status 'SUCCESS'
                    }
                } catch {
                    Write-Step "  Impossible de renommer $($_.Name): $_" -Status 'WARNING'
                }
            }
        }
    }
    
    # Create TDAH profile
    Write-Step "Création du profil TDAH..."
    $tdahPath = Join-Path $profilesRoot 'tdah'
    if (-not $script:WhatIf) {
        New-Item -ItemType Directory -Path $tdahPath -Force | Out-Null
        Write-JsonFile -FilePath (Join-Path $tdahPath 'profile.json') -Content @{ name = "TDAH" }
        Write-JsonFile -FilePath (Join-Path $tdahPath 'settings.json') -Content (Get-TDAHSettings)
        Write-JsonFile -FilePath (Join-Path $tdahPath 'keybindings.json') -Content (Get-TDAHKeybindings)
    }
    Write-Step "Profil TDAH créé" -Status 'SUCCESS'
    
    # Create DeepFocus profile
    Write-Step "Création du profil DeepFocus..."
    $deepFocusPath = Join-Path $profilesRoot 'deepfocus'
    if (-not $script:WhatIf) {
        New-Item -ItemType Directory -Path $deepFocusPath -Force | Out-Null
        Write-JsonFile -FilePath (Join-Path $deepFocusPath 'profile.json') -Content @{ name = "DeepFocus" }
        Write-JsonFile -FilePath (Join-Path $deepFocusPath 'settings.json') -Content (Get-DeepFocusSettings)
        Write-JsonFile -FilePath (Join-Path $deepFocusPath 'keybindings.json') -Content (Get-TDAHKeybindings)
    }
    Write-Step "Profil DeepFocus créé" -Status 'SUCCESS'
    
    # Update storage.json
    Write-Step "Mise à jour de storage.json..."
    if (Test-Path $storagePath) {
        $storage = Get-Content -Raw -Path $storagePath | ConvertFrom-Json
    } else {
        $storage = [pscustomobject]@{}
    }
    
    if (-not $storage.PSObject.Properties.Name.Contains('userDataProfiles')) {
        $storage | Add-Member -NotePropertyName 'userDataProfiles' -NotePropertyValue @() -Force
    }
    
    $existing = @($storage.userDataProfiles)
    if (-not ($existing | Where-Object { $_.location -eq 'tdah' })) {
        $existing += [pscustomobject]@{ location = 'tdah'; name = 'TDAH' }
    }
    if (-not ($existing | Where-Object { $_.location -eq 'deepfocus' })) {
        $existing += [pscustomobject]@{ location = 'deepfocus'; name = 'DeepFocus' }
    }
    $storage.userDataProfiles = $existing
    
    if (-not $script:WhatIf) {
        Write-JsonFile -FilePath $storagePath -Content $storage
    }
    Write-Step "storage.json mis à jour avec $($existing.Count) profils" -Status 'SUCCESS'
    
    if (-not $script:NoBackup -and -not $script:WhatIf) {
        Write-Step "Backup disponible: $backupRoot" -Status 'INFO'
    }
}

# ============================================================================
# ACTION: STATUS
# ============================================================================

function Invoke-Status {
    param([string]$ProductName)
    
    Write-Host ""
    Write-Host "╔════════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
    Write-Host "║                    État des profils VS Code                     ║" -ForegroundColor Cyan
    Write-Host "╚════════════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
    Write-Host ""
    
    $userRoot = Get-VSCodeUserRoot -ProductName $ProductName
    $profilesRoot = Join-Path $userRoot 'profiles'
    $storagePath = Join-Path (Join-Path $userRoot 'globalStorage') 'storage.json'
    
    Write-Step "Product: $ProductName"
    Write-Step "User Root: $userRoot"
    Write-Step "VS Code Running: $(if (Test-VSCodeRunning -ProductName $ProductName) { 'Oui' } else { 'Non' })"
    
    Write-Host ""
    
    # storage.json
    if (Test-Path $storagePath) {
        try {
            $storage = Get-Content -Raw -Path $storagePath | ConvertFrom-Json
            if ($storage.userDataProfiles) {
                Write-Step "Profils dans storage.json:" -Status 'SUCCESS'
                $storage.userDataProfiles | ForEach-Object {
                    Write-Host "    • $($_.name) " -NoNewline
                    Write-Host "($($_.location))" -ForegroundColor DarkGray
                }
            } else {
                Write-Step "Aucun profil dans storage.json" -Status 'WARNING'
            }
        } catch {
            Write-Step "Erreur lecture storage.json: $_" -Status 'ERROR'
        }
    } else {
        Write-Step "storage.json non trouvé" -Status 'WARNING'
    }
    
    Write-Host ""
    
    # Profile folders
    if (Test-Path $profilesRoot) {
        $folders = Get-ChildItem -Path $profilesRoot -Directory -ErrorAction SilentlyContinue
        if ($folders) {
            Write-Step "Dossiers de profils:" -Status 'SUCCESS'
            foreach ($folder in $folders) {
                $profileJson = Join-Path $folder.FullName 'profile.json'
                $settingsJson = Join-Path $folder.FullName 'settings.json'
                $keybindingsJson = Join-Path $folder.FullName 'keybindings.json'
                
                $name = $folder.Name
                if (Test-Path $profileJson) {
                    try {
                        $meta = Get-Content -Raw $profileJson | ConvertFrom-Json
                        if ($meta.name) { $name = $meta.name }
                    } catch {}
                }
                
                $hasSettings = if (Test-Path $settingsJson) { "✓" } else { "✗" }
                $hasKeybindings = if (Test-Path $keybindingsJson) { "✓" } else { "✗" }
                
                Write-Host "    • $name " -NoNewline
                Write-Host "[$hasSettings settings] [$hasKeybindings keybindings]" -ForegroundColor DarkGray
            }
        } else {
            Write-Step "Aucun dossier de profil" -Status 'WARNING'
        }
    } else {
        Write-Step "Dossier profiles/ non trouvé" -Status 'WARNING'
    }
    
    # Extension check
    Write-Host ""
    $vsCodeCmd = Get-VSCodeCommand -ProductName $ProductName
    if ($vsCodeCmd) {
        try {
            $extensions = & $vsCodeCmd --list-extensions 2>$null
            if ($extensions -match 'tdah') {
                Write-Step "Extension TDAH installée" -Status 'SUCCESS'
            } else {
                Write-Step "Extension TDAH non installée" -Status 'WARNING'
            }
        } catch {
            Write-Step "Impossible de vérifier les extensions" -Status 'WARNING'
        }
    }
}

# ============================================================================
# ACTION: VERIFY
# ============================================================================

function Invoke-Verify {
    param([string[]]$Products = @('Code', 'Code - Insiders'))
    
    Write-Host ""
    Write-Host "╔════════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
    Write-Host "║              Vérification des profils VS Code                   ║" -ForegroundColor Cyan
    Write-Host "╚════════════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
    Write-Host ""
    
    foreach ($product in $Products) {
        $userRoot = Get-VSCodeUserRoot -ProductName $product
        if (-not (Test-Path $userRoot)) { continue }
        
        $profilesRoot = Join-Path $userRoot 'profiles'
        if (-not (Test-Path $profilesRoot)) { continue }
        
        Write-Step "--- $product ---"
        
        $profiles = Get-ChildItem -Path $profilesRoot -Directory -ErrorAction SilentlyContinue | ForEach-Object {
            $meta = Join-Path $_.FullName 'profile.json'
            $name = $null
            if (Test-Path $meta) { try { $name = (Get-Content -Raw $meta | ConvertFrom-Json).name } catch {} }
            [pscustomobject]@{
                Id = $_.Name
                Name = $name
                Settings = Test-Path (Join-Path $_.FullName 'settings.json')
                Keybindings = Test-Path (Join-Path $_.FullName 'keybindings.json')
            }
        }
        
        if ($profiles) {
            $profiles | Sort-Object Name | Format-Table -AutoSize
        } else {
            Write-Step "(aucun profil)" -Status 'WARNING'
        }
    }
}

# ============================================================================
# ACTION: DUMP PROFILES
# ============================================================================

function Invoke-DumpProfiles {
    param([string]$ProductName)
    
    $userRoot = Get-VSCodeUserRoot -ProductName $ProductName
    $storagePath = Join-Path (Join-Path $userRoot 'globalStorage') 'storage.json'
    
    Write-Step "storage.json: $storagePath"
    
    if (-not (Test-Path $storagePath)) {
        Write-Step "storage.json non trouvé" -Status 'ERROR'
        exit 1
    }
    
    try {
        $json = Get-Content -Raw -Path $storagePath | ConvertFrom-Json
    } catch {
        Write-Step "Erreur JSON: $_" -Status 'ERROR'
        exit 1
    }
    
    if ($json.userDataProfiles) {
        $items = @($json.userDataProfiles)
        if ($items) {
            $items | Select-Object name, location | Format-Table -AutoSize
        } else {
            Write-Step "(userDataProfiles vide)"
        }
    } else {
        Write-Step "(userDataProfiles absent)"
    }
}

# ============================================================================
# ACTION: CLEANUP
# ============================================================================

function Invoke-Cleanup {
    param([string[]]$Products = @('Code', 'Code - Insiders'))
    
    Write-Host ""
    Write-Host "╔════════════════════════════════════════════════════════════════╗" -ForegroundColor Yellow
    Write-Host "║              Nettoyage des profils orphelins                    ║" -ForegroundColor Yellow
    Write-Host "╚════════════════════════════════════════════════════════════════╝" -ForegroundColor Yellow
    Write-Host ""
    
    foreach ($product in $Products) {
        $userRoot = Get-VSCodeUserRoot -ProductName $product
        if (-not (Test-Path $userRoot)) { continue }
        
        $profilesRoot = Join-Path $userRoot 'profiles'
        if (-not (Test-Path $profilesRoot)) { continue }
        
        $orphans = Get-ChildItem -Path $profilesRoot -Directory -ErrorAction SilentlyContinue | Where-Object {
            $meta = Join-Path $_.FullName 'profile.json'
            -not (Test-Path $meta) -or -not ((Get-Content -Raw $meta -ErrorAction SilentlyContinue | ConvertFrom-Json -ErrorAction SilentlyContinue).name)
        }
        
        if (-not $orphans) {
            Write-Step "[$product] Aucun profil orphelin"
            continue
        }
        
        Write-Step "[$product] Profils orphelins trouvés:" -Status 'WARNING'
        $orphans | ForEach-Object { Write-Host "    - $($_.Name)" }
        
        if (-not $script:WhatIf) {
            foreach ($orphan in $orphans) {
                try {
                    Remove-Item -Recurse -Force -Path $orphan.FullName
                    Write-Step "  Supprimé: $($orphan.Name)" -Status 'SUCCESS'
                } catch {
                    Write-Step "  Échec suppression $($orphan.Name): $_" -Status 'ERROR'
                }
            }
        } else {
            Write-Step "[WhatIf] Utilisez sans -WhatIf pour supprimer"
        }
    }
}

# ============================================================================
# ACTION: UPDATE STORAGE
# ============================================================================

function Invoke-UpdateStorage {
    param([string]$ProductName)
    
    Write-Host ""
    Write-Host "╔════════════════════════════════════════════════════════════════╗" -ForegroundColor Magenta
    Write-Host "║              Mise à jour de storage.json                        ║" -ForegroundColor Magenta
    Write-Host "╚════════════════════════════════════════════════════════════════╝" -ForegroundColor Magenta
    Write-Host ""
    
    $userRoot = Get-VSCodeUserRoot -ProductName $ProductName
    $profilesRoot = Join-Path $userRoot 'profiles'
    $storagePath = Join-Path (Join-Path $userRoot 'globalStorage') 'storage.json'
    
    Assert-VSCodeClosed -ProductName $ProductName
    
    if (-not (Test-Path $profilesRoot)) {
        Write-Step "Dossier profiles non trouvé: $profilesRoot" -Status 'ERROR'
        exit 1
    }
    
    if (-not (Test-Path $storagePath)) {
        Write-Step "storage.json non trouvé: $storagePath" -Status 'ERROR'
        exit 1
    }
    
    Write-Step "Lecture de $storagePath"
    $storage = Get-Content -Raw -Path $storagePath | ConvertFrom-Json
    
    Write-Step "Scan de $profilesRoot"
    $entries = @()
    Get-ChildItem -Path $profilesRoot -Directory -ErrorAction SilentlyContinue | ForEach-Object {
        $metaPath = Join-Path $_.FullName 'profile.json'
        if (Test-Path $metaPath) {
            try {
                $meta = Get-Content -Raw -Path $metaPath | ConvertFrom-Json
                if ($meta.name) {
                    $entries += [pscustomobject]@{ location = $_.Name; name = $meta.name }
                }
            } catch {}
        }
    }
    
    if (-not $entries) {
        Write-Step "Aucun profil avec métadonnées trouvé" -Status 'WARNING'
    }
    
    # Merge or replace
    if ($script:Replace -or -not $storage.PSObject.Properties.Name.Contains('userDataProfiles')) {
        $storage | Add-Member -NotePropertyName 'userDataProfiles' -NotePropertyValue @() -Force
    }
    
    $existing = @()
    if ($storage.userDataProfiles) { $existing = @($storage.userDataProfiles) }
    
    if ($script:Replace) {
        $storage.userDataProfiles = $entries
    } else {
        $map = @{}
        foreach ($e in $existing) { $map[$e.location] = $e }
        foreach ($e in $entries) { if (-not $map.ContainsKey($e.location)) { $existing += $e } }
        $storage.userDataProfiles = $existing
    }
    
    # Backup and write
    if (-not $script:WhatIf) {
        $backup = "$storagePath.bak"
        Copy-Item -Force -Path $storagePath -Destination $backup
        Write-Step "Backup: $backup"
        
        Write-JsonFile -FilePath $storagePath -Content $storage
    }
    
    Write-Step "userDataProfiles mis à jour avec $($storage.userDataProfiles.Count) entrées" -Status 'SUCCESS'
}

# ============================================================================
# ACTION: REWRITE UTF8
# ============================================================================

function Invoke-RewriteUTF8 {
    param([string]$FilePath)
    
    if (-not $FilePath) {
        Write-Step "Paramètre -Path requis" -Status 'ERROR'
        exit 1
    }
    
    if (-not (Test-Path -LiteralPath $FilePath)) {
        Write-Step "Fichier non trouvé: $FilePath" -Status 'ERROR'
        exit 1
    }
    
    if ($script:WhatIf) {
        Write-Step "[WhatIf] Would rewrite: $FilePath"
        return
    }
    
    $content = Get-Content -LiteralPath $FilePath -Raw
    [System.IO.File]::WriteAllText($FilePath, $content, [System.Text.UTF8Encoding]::new($false))
    Write-Step "Réécrit en UTF-8 sans BOM: $FilePath" -Status 'SUCCESS'
}

# ============================================================================
# ACTION: BUILD
# ============================================================================

function Invoke-Build {
    Write-Host ""
    Write-Host "╔════════════════════════════════════════════════════════════════╗" -ForegroundColor Magenta
    Write-Host "║                         Build Phase                             ║" -ForegroundColor Magenta
    Write-Host "╚════════════════════════════════════════════════════════════════╝" -ForegroundColor Magenta
    Write-Host ""
    
    # Validate themes
    Write-Step "Validation des thèmes..."
    $themesPath = Join-Path $ScriptRoot 'tdah-extension\themes'
    
    if (-not (Test-Path $themesPath)) {
        Write-Step "Dossier themes non trouvé: $themesPath" -Status 'ERROR'
        return $false
    }
    
    $themeFiles = Get-ChildItem -Path $themesPath -Filter '*.json' -ErrorAction SilentlyContinue
    $validCount = 0
    
    foreach ($themeFile in $themeFiles) {
        try {
            $content = Get-Content -Path $themeFile.FullName -Raw
            $jsonContent = $content -replace '//.*$', '' -replace '/\*[\s\S]*?\*/', ''
            $null = $jsonContent | ConvertFrom-Json
            Write-Step "  ✓ $($themeFile.Name)" -Status 'SUCCESS'
            $validCount++
        } catch {
            Write-Step "  ✗ $($themeFile.Name): $_" -Status 'ERROR'
        }
    }
    
    if ($validCount -eq $themeFiles.Count) {
        Write-Step "Tous les thèmes ($validCount) sont valides" -Status 'SUCCESS'
        return $true
    }
    
    return $false
}

# ============================================================================
# ACTION: INSTALL THEME
# ============================================================================

function Invoke-InstallTheme {
    param([string]$VSCodeCmd)
    
    Write-Step "Installation de l'extension TDAH theme..."
    
    $extensionPath = Join-Path $ScriptRoot 'tdah-extension'
    
    if (-not (Test-Path $extensionPath)) {
        Write-Step "Dossier extension non trouvé: $extensionPath" -Status 'ERROR'
        return $false
    }
    
    try {
        $output = & $VSCodeCmd --install-extension $extensionPath --force 2>&1
        if ($LASTEXITCODE -eq 0) {
            Write-Step "Extension installée" -Status 'SUCCESS'
            return $true
        }
    } catch {}
    
    # Try VSIX
    $vsixFile = Get-ChildItem -Path $extensionPath -Filter '*.vsix' -ErrorAction SilentlyContinue | Select-Object -First 1
    if ($vsixFile) {
        try {
            & $VSCodeCmd --install-extension $vsixFile.FullName --force
            if ($LASTEXITCODE -eq 0) {
                Write-Step "Extension installée depuis VSIX" -Status 'SUCCESS'
                return $true
            }
        } catch {}
    }
    
    Write-Step "Installation manuelle requise: code --install-extension .\tdah-extension" -Status 'WARNING'
    return $false
}

# ============================================================================
# ACTION: INSTALL FONT
# ============================================================================

function Invoke-InstallFont {
    $platform = Get-OSPlatform
    
    Write-Step "Installation de FiraCode Nerd Font..."
    
    # Check if already installed (Windows)
    if ($platform -eq 'Windows') {
        $fontInstalled = Get-ChildItem -Path "$env:LOCALAPPDATA\Microsoft\Windows\Fonts" -Filter "*FiraCode*Nerd*" -ErrorAction SilentlyContinue
        if (-not $fontInstalled) {
            $fontInstalled = Get-ChildItem -Path "$env:WINDIR\Fonts" -Filter "*FiraCode*Nerd*" -ErrorAction SilentlyContinue
        }
        if ($fontInstalled) {
            Write-Step "FiraCode Nerd Font déjà installée" -Status 'SUCCESS'
            return $true
        }
    }
    
    switch ($platform) {
        'Windows' {
            if (Get-Command 'choco' -ErrorAction SilentlyContinue) {
                Write-Step "Installation via Chocolatey..."
                & choco install nerd-fonts-firacode -y
                return $true
            }
            if (Get-Command 'scoop' -ErrorAction SilentlyContinue) {
                Write-Step "Installation via Scoop..."
                & scoop bucket add nerd-fonts 2>$null
                & scoop install nerd-fonts/FiraCode-NF
                return $true
            }
            Write-Step "Installation manuelle: https://www.nerdfonts.com/font-downloads" -Status 'INFO'
        }
        'macOS' {
            if (Get-Command 'brew' -ErrorAction SilentlyContinue) {
                & brew tap homebrew/cask-fonts
                & brew install --cask font-fira-code-nerd-font
                return $true
            }
        }
        'Linux' {
            Write-Step "Installation manuelle requise:" -Status 'INFO'
            Write-Host "    mkdir -p ~/.local/share/fonts && cd ~/.local/share/fonts"
            Write-Host "    curl -fLo FiraCode.zip https://github.com/ryanoasis/nerd-fonts/releases/latest/download/FiraCode.zip"
            Write-Host "    unzip FiraCode.zip && fc-cache -fv"
        }
    }
    return $false
}

# ============================================================================
# ACTION: HELP
# ============================================================================

function Show-Help {
    Write-Host ""
    Write-Host "╔════════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
    Write-Host "║          TDAH VS Code Profiles - Script unifié                  ║" -ForegroundColor Cyan
    Write-Host "╚════════════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
    Write-Host ""
    
    Write-Host "  INSTALLATION:" -ForegroundColor Yellow
    Write-Host "    -Action Install          Installation complète (défaut)"
    Write-Host "    -Action InstallProfiles  Installe TDAH + DeepFocus dans AppData"
    Write-Host "    -Action InstallTheme     Installe l'extension de thème"
    Write-Host "    -Action InstallFont      Installe FiraCode Nerd Font"
    Write-Host ""
    
    Write-Host "  DIAGNOSTIC:" -ForegroundColor Yellow
    Write-Host "    -Action Status           État des profils et configuration"
    Write-Host "    -Action Verify           Vérifie l'intégrité des profils"
    Write-Host "    -Action DumpProfiles     Liste les profils de storage.json"
    Write-Host ""
    
    Write-Host "  MAINTENANCE:" -ForegroundColor Yellow
    Write-Host "    -Action Cleanup          Supprime les profils orphelins"
    Write-Host "    -Action UpdateStorage    Met à jour storage.json"
    Write-Host "    -Action RewriteUTF8      Convertit un fichier en UTF-8 sans BOM"
    Write-Host ""
    
    Write-Host "  BUILD:" -ForegroundColor Yellow
    Write-Host "    -Action Build            Valide les thèmes"
    Write-Host ""
    
    Write-Host "  OPTIONS:" -ForegroundColor Yellow
    Write-Host "    -Product <name>          Code, Code - Insiders, VSCodium"
    Write-Host "    -WhatIf                  Prévisualise sans appliquer"
    Write-Host "    -Force                   Force même si VS Code tourne"
    Write-Host "    -NoBackup                Désactive le backup automatique"
    Write-Host "    -Replace                 Remplace au lieu de merger (UpdateStorage)"
    Write-Host "    -Path <file>             Fichier cible (RewriteUTF8)"
    Write-Host ""
    
    Write-Host "  EXEMPLES:" -ForegroundColor Yellow
    Write-Host "    ./install.ps1                              # Installation complète"
    Write-Host "    ./install.ps1 -Action Status               # Voir l'état"
    Write-Host "    ./install.ps1 -Action InstallProfiles -WhatIf  # Prévisualiser"
    Write-Host "    ./install.ps1 -Action Cleanup -Force       # Nettoyer"
    Write-Host ""
}

# ============================================================================
# MAIN EXECUTION
# ============================================================================

# Resolve product
$script:TargetProduct = if ($Product) { $Product } else { Find-VSCodeProduct }
if (-not $script:TargetProduct -and $Action -notin @('Help', 'Build', 'RewriteUTF8')) {
    Write-Step "VS Code non trouvé. Installez VS Code ou spécifiez -Product" -Status 'ERROR'
    exit 1
}

switch ($Action) {
    'Help' {
        Show-Help
    }
    
    'Install' {
        Write-Host ""
        Write-Host "╔════════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
        Write-Host "║          TDAH VS Code Theme - Installation complète            ║" -ForegroundColor Cyan
        Write-Host "╚════════════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
        Write-Host ""
        
        Write-Step "Plateforme: $(Get-OSPlatform)"
        Write-Step "Produit: $script:TargetProduct"
        
        $vsCodeCmd = Get-VSCodeCommand -ProductName $script:TargetProduct
        
        # Build
        if (-not (Invoke-Build)) {
            Write-Step "Build échoué" -Status 'ERROR'
            exit 1
        }
        
        # Install profiles to AppData
        Write-Host ""
        Invoke-InstallProfiles -ProductName $script:TargetProduct
        
        # Install theme extension
        Write-Host ""
        if ($vsCodeCmd) {
            Invoke-InstallTheme -VSCodeCmd $vsCodeCmd
        }
        
        # Install font
        if (-not $SkipFont) {
            Write-Host ""
            Invoke-InstallFont
        }
        
        # Summary
        Write-Host ""
        Write-Host "╔════════════════════════════════════════════════════════════════╗" -ForegroundColor Green
        Write-Host "║                    Installation terminée!                       ║" -ForegroundColor Green
        Write-Host "╚════════════════════════════════════════════════════════════════╝" -ForegroundColor Green
        Write-Host ""
        Write-Step "Profils créés: TDAH, DeepFocus" -Status 'SUCCESS'
        Write-Step "Activez un profil: Ctrl+Shift+P → 'Profiles: Switch Profile'" -Status 'INFO'
    }
    
    'InstallProfiles' {
        Invoke-InstallProfiles -ProductName $script:TargetProduct
    }
    
    'InstallTheme' {
        $vsCodeCmd = Get-VSCodeCommand -ProductName $script:TargetProduct
        if ($vsCodeCmd) {
            Invoke-InstallTheme -VSCodeCmd $vsCodeCmd
        } else {
            Write-Step "Commande VS Code non trouvée" -Status 'ERROR'
        }
    }
    
    'InstallFont' {
        Invoke-InstallFont
    }
    
    'Status' {
        Invoke-Status -ProductName $script:TargetProduct
    }
    
    'Verify' {
        Invoke-Verify
    }
    
    'DumpProfiles' {
        Invoke-DumpProfiles -ProductName $script:TargetProduct
    }
    
    'Cleanup' {
        Invoke-Cleanup
    }
    
    'UpdateStorage' {
        Invoke-UpdateStorage -ProductName $script:TargetProduct
    }
    
    'RewriteUTF8' {
        Invoke-RewriteUTF8 -FilePath $Path
    }
    
    'Build' {
        Invoke-Build
    }
    
    'Uninstall' {
        $vsCodeCmd = Get-VSCodeCommand -ProductName $script:TargetProduct
        if ($vsCodeCmd) {
            & $vsCodeCmd --uninstall-extension 'tdah.tdah-theme-minimal' 2>&1 | Out-Null
            Write-Step "Extension désinstallée" -Status 'SUCCESS'
        }
    }
}
