#!/usr/bin/env pwsh
# MSVC Portable Setup Script
# This script downloads MSVC, installs it, and configures your shell environments

param(
    [switch]$SkipDownload,
    [switch]$SkipPowerShell,
    [switch]$SkipBash
)

$ErrorActionPreference = "Stop"
$scriptRoot = $PSScriptRoot

Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host "MSVC Portable Setup" -ForegroundColor Cyan
Write-Host "========================================`n" -ForegroundColor Cyan

# Step 1: Download and install MSVC
if (-not $SkipDownload) {
    Write-Host "[1/3] Downloading and installing MSVC..." -ForegroundColor Yellow

    $pythonScript = Join-Path $scriptRoot "portable-msvc.py"

    if (-not (Test-Path $pythonScript)) {
        Write-Host "ERROR: portable-msvc.py not found at $pythonScript" -ForegroundColor Red
        exit 1
    }

    # Check if Python is available
    try {
        $pythonCmd = Get-Command python -ErrorAction Stop
        Write-Host "Found Python: $($pythonCmd.Source)" -ForegroundColor Green
    } catch {
        Write-Host "ERROR: Python not found. Please install Python first." -ForegroundColor Red
        exit 1
    }

    # Run the download script
    Push-Location $scriptRoot
    try {
        python portable-msvc.py
        if ($LASTEXITCODE -ne 0) {
            Write-Host "ERROR: portable-msvc.py failed with exit code $LASTEXITCODE" -ForegroundColor Red
            exit $LASTEXITCODE
        }
    } finally {
        Pop-Location
    }

    Write-Host "MSVC downloaded and installed successfully!`n" -ForegroundColor Green
} else {
    Write-Host "[1/3] Skipping MSVC download (--SkipDownload specified)`n" -ForegroundColor Gray
}

# Step 2: Configure PowerShell profile
if (-not $SkipPowerShell) {
    Write-Host "[2/3] Configuring PowerShell profile..." -ForegroundColor Yellow

    $profilePath = $PROFILE
    $msvcShellPath = Join-Path $scriptRoot "msvc-shell.ps1"

    # Create profile directory if it doesn't exist
    $profileDir = Split-Path -Parent $profilePath
    if (-not (Test-Path $profileDir)) {
        New-Item -ItemType Directory -Path $profileDir -Force | Out-Null
        Write-Host "Created profile directory: $profileDir" -ForegroundColor Gray
    }

    # Create profile file if it doesn't exist
    if (-not (Test-Path $profilePath)) {
        New-Item -ItemType File -Path $profilePath -Force | Out-Null
        Write-Host "Created PowerShell profile: $profilePath" -ForegroundColor Gray
    }

    # Check if Enable-MSVC function already exists
    $profileContent = Get-Content $profilePath -Raw -ErrorAction SilentlyContinue
    if ($profileContent -match "function Enable-MSVC") {
        Write-Host "Enable-MSVC function already exists in PowerShell profile" -ForegroundColor Gray
    } else {
        # Add the function
        $functionCode = @"

# MSVC Portable Environment
function Enable-MSVC {
    `$msvcShell = "$msvcShellPath"
    if (Test-Path `$msvcShell) {
        . `$msvcShell
    } else {
        Write-Host "ERROR: msvc-shell.ps1 not found at `$msvcShell" -ForegroundColor Red
    }
}
"@
        Add-Content -Path $profilePath -Value $functionCode
        Write-Host "Added Enable-MSVC function to PowerShell profile" -ForegroundColor Green
    }

    Write-Host "PowerShell profile configured!`n" -ForegroundColor Green
} else {
    Write-Host "[2/3] Skipping PowerShell configuration (--SkipPowerShell specified)`n" -ForegroundColor Gray
}

# Step 3: Configure Bash profile
if (-not $SkipBash) {
    Write-Host "[3/3] Configuring Bash profile..." -ForegroundColor Yellow

    $bashProfilePath = Join-Path $env:USERPROFILE ".bash_profile"
    $bashrcPath = Join-Path $env:USERPROFILE ".bashrc"

    # Convert script root to Unix-style path for git-bash
      $scriptRootUnix = $scriptRoot -replace '\\', '/'
      if ($scriptRootUnix -match '^([A-Z]):') {
          $driveLetter = $matches[1].ToLower()
          $scriptRootUnix = $scriptRootUnix -replace '^[A-Z]:', "/$driveLetter"
      }
      $msvcShellBash = "$scriptRootUnix/msvc-shell.sh"

    # Determine which file to use (.bash_profile or .bashrc)
    $targetBashProfile = $bashProfilePath
    if ((Test-Path $bashrcPath) -and -not (Test-Path $bashProfilePath)) {
        $targetBashProfile = $bashrcPath
    }

    # Create bash profile if it doesn't exist
    if (-not (Test-Path $targetBashProfile)) {
        New-Item -ItemType File -Path $targetBashProfile -Force | Out-Null
        Write-Host "Created Bash profile: $targetBashProfile" -ForegroundColor Gray
    }

    # Check if enable-msvc function already exists
    $bashProfileContent = Get-Content $targetBashProfile -Raw -ErrorAction SilentlyContinue
    if ($bashProfileContent -match "enable-msvc\(\)") {
        Write-Host "enable-msvc function already exists in Bash profile" -ForegroundColor Gray
    } else {
        # Add the function
        $bashFunctionCode = @"

# MSVC Portable Environment
enable-msvc() {
    local msvc_shell="$msvcShellBash"
    if [ -f "`$msvc_shell" ]; then
        source "`$msvc_shell"
    else
        echo "ERROR: msvc-shell.sh not found at `$msvc_shell"
    fi
}
"@
        Add-Content -Path $targetBashProfile -Value $bashFunctionCode
        Write-Host "Added enable-msvc function to Bash profile ($targetBashProfile)" -ForegroundColor Green
    }

    # If using .bash_profile, ensure it sources .bashrc
    if ($targetBashProfile -eq $bashProfilePath -and (Test-Path $bashrcPath)) {
        $bashProfileContent = Get-Content $bashProfilePath -Raw -ErrorAction SilentlyContinue
        if ($bashProfileContent -notmatch "\.bashrc") {
            $sourcebashrc = @"

# Source .bashrc if it exists
if [ -f ~/.bashrc ]; then
    . ~/.bashrc
fi
"@
            Add-Content -Path $bashProfilePath -Value $sourcebashrc
            Write-Host "Configured .bash_profile to source .bashrc" -ForegroundColor Gray
        }
    }

    Write-Host "Bash profile configured!`n" -ForegroundColor Green
} else {
    Write-Host "[3/3] Skipping Bash configuration (--SkipBash specified)`n" -ForegroundColor Gray
}

# Summary
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Setup Complete!" -ForegroundColor Green
Write-Host "========================================`n" -ForegroundColor Cyan

Write-Host "Usage:" -ForegroundColor White
Write-Host "  PowerShell: " -NoNewline; Write-Host "Enable-MSVC" -ForegroundColor Yellow
Write-Host "  Bash:       " -NoNewline; Write-Host "enable-msvc" -ForegroundColor Yellow
Write-Host ""
Write-Host "Note: Restart your shell or run the following to reload profiles:" -ForegroundColor Gray
Write-Host "  PowerShell: " -NoNewline; Write-Host ". `$PROFILE" -ForegroundColor Yellow
Write-Host "  Bash:       " -NoNewline; Write-Host "source ~/.bash_profile" -ForegroundColor Yellow
Write-Host ""
