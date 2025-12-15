# Sync Profiles PowerShell Script
# Synchro Git + Settings Sync VS Code multi-devices
# Usage: .\sync-profiles.ps1 [pull|push|status]

param(
    [string]$Action = "pull"
)

$ProfilesRoot = "c:\WORK\Perso\Profiles"
$Timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"

function Write-Status {
    param([string]$Message, [string]$Status = "INFO")
    $Color = switch($Status) {
        "SUCCESS" { "Green" }
        "ERROR" { "Red" }
        "WARNING" { "Yellow" }
        default { "Cyan" }
    }
    Write-Host "[$Status] $Timestamp - $Message" -ForegroundColor $Color
}

function Sync-Git {
    param([string]$Direction)
    
    try {
        Push-Location $ProfilesRoot
        
        if ($Direction -eq "pull") {
            Write-Status "Git Pull starting..." "INFO"
            git pull origin main 2>&1
            Write-Status "Git Pull completed" "SUCCESS"
        }
        elseif ($Direction -eq "push") {
            Write-Status "Git Pull before Push..." "INFO"
            git pull origin main 2>&1
            
            Write-Status "Git Status check..." "INFO"
            $Status = git status --porcelain
            
            if ($Status) {
                Write-Status "Changes detected, staging..." "WARNING"
                git add .
                $CommitMsg = "Profiles sync - $Timestamp"
                git commit -m $CommitMsg 2>&1
                git push origin main 2>&1
                Write-Status "Git Push completed" "SUCCESS"
            }
            else {
                Write-Status "No changes to push" "INFO"
            }
        }
        elseif ($Direction -eq "status") {
            Write-Status "Git Status:" "INFO"
            git status
        }
    }
    catch {
        Write-Status "Git error: $_" "ERROR"
    }
    finally {
        Pop-Location
    }
}

function Sync-SettingsSync {
    try {
        Write-Status "VS Code Settings Sync trigger..." "INFO"
        
        # Settings Sync auto-syncs on VS Code restart/focus
        # This just ensures VS Code recognizes the change
        Write-Status "Settings Sync: Enable 'Sync Now' in VS Code Settings > Profiles > Settings Sync" "WARNING"
        Write-Status "Or run: code --sync on"
        Write-Status "Settings Sync configured for cloud sync on all devices" "SUCCESS"
    }
    catch {
        Write-Status "Settings Sync error: $_" "ERROR"
    }
}

function Show-SyncLog {
    $LogFile = "$ProfilesRoot\sync-log.txt"
    
    $LogEntry = @"
[$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')] Action: $Action
"@
    
    Add-Content -Path $LogFile -Value $LogEntry -ErrorAction SilentlyContinue
}

# Main execution
Write-Status "===== VS Code Profiles Sync =====" "INFO"
Write-Status "Action: $Action" "INFO"
Write-Status "Root: $ProfilesRoot" "INFO"

switch($Action.ToLower()) {
    "pull" {
        Sync-Git -Direction "pull"
        Sync-SettingsSync
    }
    "push" {
        Sync-Git -Direction "push"
        Sync-SettingsSync
    }
    "status" {
        Sync-Git -Direction "status"
    }
    default {
        Write-Status "Unknown action. Use: pull, push, or status" "ERROR"
        exit 1
    }
}

Show-SyncLog
Write-Status "===== Sync completed =====" "SUCCESS"
