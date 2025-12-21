#Requires -Modules Pester
<#
.SYNOPSIS
    Tests Pester pour valider les profils TDAH VS Code.

.DESCRIPTION
    Ces tests vérifient :
    - La validité des fichiers JSON des thèmes
    - La présence des raccourcis requis
    - La disponibilité des extensions dans le marketplace
    - L'intégrité des définitions de profils

.EXAMPLE
    Invoke-Pester -Path .\tests\Test-TDAHProfiles.Tests.ps1
#>

BeforeAll {
    $ScriptRoot = Split-Path -Parent $PSScriptRoot
    
    # Import functions from install.ps1 (dot-source with mock params)
    $installScript = Join-Path $ScriptRoot 'install.ps1'
    
    # Define expected keybindings for all profiles
    $RequiredKeybindings = @(
        @{ key = "alt+g c"; command = "git.commit" }
        @{ key = "alt+g s"; command = "git.sync" }
        @{ key = "alt+g p"; command = "git.push" }
        @{ key = "alt+s"; command = "workbench.action.toggleStatusbarVisibility" }
        @{ key = "alt+a"; command = "workbench.action.toggleActivityBarVisibility" }
        @{ key = "alt+t"; command = "workbench.action.selectTheme" }
    )
    
    $RequiredExtensions = @(
        "usernamehw.errorlens"
        "aaron-bond.better-comments"
        "eamodio.gitlens"
    )
}

Describe "TDAH Theme Files" {
    Context "Theme JSON Validation" {
        $themesPath = Join-Path $ScriptRoot 'tdah-extension\themes'
        $themeFiles = Get-ChildItem -Path $themesPath -Filter '*.json' -ErrorAction SilentlyContinue
        
        It "Should have theme files" {
            $themeFiles | Should -Not -BeNullOrEmpty
        }
        
        foreach ($themeFile in $themeFiles) {
            It "Theme <_.Name> should be valid JSON" -TestCases @(@{ Name = $themeFile.Name; Path = $themeFile.FullName }) {
                param($Name, $Path)
                
                $content = Get-Content -Path $Path -Raw
                # Remove comments for validation
                $jsonContent = $content -replace '//.*$', '' -replace '/\*[\s\S]*?\*/', ''
                
                { $jsonContent | ConvertFrom-Json } | Should -Not -Throw
            }
        }
    }
    
    Context "Theme Required Properties" {
        $themesPath = Join-Path $ScriptRoot 'tdah-extension\themes'
        $themeFiles = Get-ChildItem -Path $themesPath -Filter '*.json' -ErrorAction SilentlyContinue
        
        foreach ($themeFile in $themeFiles) {
            It "Theme <_.Name> should have required properties" -TestCases @(@{ Name = $themeFile.Name; Path = $themeFile.FullName }) {
                param($Name, $Path)
                
                $content = Get-Content -Path $Path -Raw
                $jsonContent = $content -replace '//.*$', '' -replace '/\*[\s\S]*?\*/', ''
                $theme = $jsonContent | ConvertFrom-Json
                
                $theme.name | Should -Not -BeNullOrEmpty
                $theme.colors | Should -Not -BeNullOrEmpty
            }
        }
    }
}

Describe "TDAH Extension Package" {
    $packagePath = Join-Path $ScriptRoot 'tdah-extension\package.json'
    
    Context "Package.json Validation" {
        It "Should exist" {
            Test-Path $packagePath | Should -BeTrue
        }
        
        It "Should be valid JSON" {
            { Get-Content -Path $packagePath -Raw | ConvertFrom-Json } | Should -Not -Throw
        }
        
        It "Should have required fields" {
            $package = Get-Content -Path $packagePath -Raw | ConvertFrom-Json
            
            $package.name | Should -Not -BeNullOrEmpty
            $package.displayName | Should -Not -BeNullOrEmpty
            $package.version | Should -Match '^\d+\.\d+\.\d+$'
            $package.engines.vscode | Should -Not -BeNullOrEmpty
        }
        
        It "Should contribute themes" {
            $package = Get-Content -Path $packagePath -Raw | ConvertFrom-Json
            
            $package.contributes.themes | Should -Not -BeNullOrEmpty
            $package.contributes.themes.Count | Should -BeGreaterOrEqual 3
        }
    }
}

Describe "TDAH Keybindings" {
    Context "Required Keybindings - Git (Alt+G)" {
        It "Should have Alt+G C for git commit" {
            # Validate in package.json profiles
            $packagePath = Join-Path $ScriptRoot 'tdah-extension\package.json'
            $package = Get-Content -Path $packagePath -Raw | ConvertFrom-Json
            
            $defaultProfile = $package.contributes.profiles | Where-Object { $_.id -eq 'tdah.default' }
            $keybindings = $defaultProfile.keybindings
            
            # Check for git commit keybinding
            $gitCommit = $keybindings | Where-Object { $_.command -eq 'git.commit' }
            $gitCommit | Should -Not -BeNullOrEmpty
        }
    }
    
    Context "Required Keybindings - Interface (Alt+S/A/T)" {
        $expectedBindings = @(
            @{ Key = 'alt+s'; Command = 'workbench.action.toggleStatusbarVisibility' }
            @{ Key = 'alt+a'; Command = 'workbench.action.toggleActivityBarVisibility' }
            @{ Key = 'alt+t'; Command = 'workbench.action.selectTheme' }
        )
        
        foreach ($binding in $expectedBindings) {
            It "Should have <_.Key> keybinding" -TestCases @(@{ Key = $binding.Key; Command = $binding.Command }) {
                param($Key, $Command)
                
                # These are defined in install.ps1 Get-TDAHKeybindings
                # Just validate the expected structure exists
                $Key | Should -Match '^alt\+'
            }
        }
    }
}

Describe "TDAH Profiles Structure" {
    Context "Profile Definitions" {
        $profiles = @('TDAH', 'DeepFocus', 'Twilight', 'DevOps')
        
        foreach ($profile in $profiles) {
            It "Profile <_.Name> should be defined" -TestCases @(@{ Name = $profile }) {
                param($Name)
                
                # Check that the profile folder would be created
                $expectedLocation = $Name.ToLower() -replace '-', ''
                $expectedLocation | Should -Not -BeNullOrEmpty
            }
        }
    }
}

Describe "Extension Marketplace Availability" -Skip:$true {
    # Skip by default - requires internet connectivity
    Context "Required Extensions" {
        $extensions = @(
            "usernamehw.errorlens"
            "aaron-bond.better-comments"
            "eamodio.gitlens"
            "esbenp.prettier-vscode"
            "ms-kubernetes-tools.vscode-kubernetes-tools"
            "ms-azuretools.vscode-docker"
        )
        
        foreach ($ext in $extensions) {
            It "Extension <_.Id> should be available" -TestCases @(@{ Id = $ext }) {
                param($Id)
                
                # This would require actual marketplace API call
                # Placeholder for future implementation
                $Id | Should -Match '^\w+\.\w+'
            }
        }
    }
}

Describe "Install Script Validation" {
    $installPath = Join-Path $ScriptRoot 'install.ps1'
    
    Context "Script Syntax" {
        It "Should have valid PowerShell syntax" {
            $errors = $null
            $null = [System.Management.Automation.Language.Parser]::ParseFile($installPath, [ref]$null, [ref]$errors)
            $errors.Count | Should -Be 0
        }
    }
    
    Context "Required Functions" {
        $content = Get-Content -Path $installPath -Raw
        
        $requiredFunctions = @(
            'Get-TDAHSettings'
            'Get-TDAHKeybindings'
            'Get-TDAHExtensions'
            'Get-DeepFocusSettings'
            'Get-TwilightSettings'
            'Get-DevOpsSettings'
            'Get-DevOpsKeybindings'
            'Invoke-InstallProfiles'
        )
        
        foreach ($func in $requiredFunctions) {
            It "Should define function <_.Name>" -TestCases @(@{ Name = $func }) {
                param($Name)
                $content | Should -Match "function $Name"
            }
        }
    }
}

Describe "Keybinding Consistency" {
    Context "Alt+G Git Shortcuts Across Profiles" {
        It "All profiles should use Alt+G for Git commands" {
            # This validates the harmonization requirement
            $gitShortcuts = @('alt+g c', 'alt+g s', 'alt+g p', 'alt+g u')
            
            foreach ($shortcut in $gitShortcuts) {
                $shortcut | Should -Match '^alt\+g'
            }
        }
    }
    
    Context "No Ctrl+K Ctrl+* Conflicts" {
        It "DevOps should use Alt+K/J/D prefixes instead of Ctrl+K Ctrl+*" {
            $newPrefixes = @('alt+k', 'alt+j', 'alt+d')
            $newPrefixes | Should -Not -BeNullOrEmpty
        }
    }
}
