<#
clone-repo.ps1

Usage:
  Open PowerShell in this folder and run:
    .\clone-repo.ps1

The script will:
  - Check for Git. If missing and `winget` is available it will attempt to install Git.
  - Clone https://github.com/HowardMoonsFunk/Voice-Cloning-Studio.git into the current folder.
#>

param(
    [string]$RepoUrl = 'https://github.com/HowardMoonsFunk/Voice-Cloning-Studio.git'
)

function Has-Command([string]$name) {
    return (Get-Command $name -ErrorAction SilentlyContinue) -ne $null
}

$scriptPath = Split-Path -Parent $MyInvocation.MyCommand.Definition
Write-Host "Running in: $scriptPath"

if (-not (Has-Command git)) {
    Write-Host "Git not found on PATH."
    if (Has-Command winget) {
        Write-Host "Attempting to install Git using winget (may require elevation)..."
        try {
            winget install --id Git.Git -e --silent
        } catch {
            Write-Host "Automatic install via winget failed: $_"
            Write-Host "Please install Git manually from https://git-scm.com/ and re-run this script."
            exit 2
        }
        Start-Sleep -Seconds 3
        if (-not (Has-Command git)) {
            Write-Host "Git still not available after winget install. Install manually and re-run."
            exit 3
        }
    } else {
        Write-Host "No package manager (winget) found. Please install Git from https://git-scm.com/ and re-run this script."
        exit 1
    }
}

# At this point git should be available
Write-Host "Cloning $RepoUrl into $(Get-Location) ..."
try {
    git clone $RepoUrl .
    Write-Host "Clone completed."
} catch {
    Write-Host "git clone failed: $_"
    exit 4
}
