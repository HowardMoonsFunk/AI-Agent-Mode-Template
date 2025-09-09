<#
env-installer.ps1

Unified environment checker and installer for this workspace.

Features:
- Detect and optionally install via winget, Chocolatey, or Scoop:
  - git, git-lfs, miniconda, python, node, ffmpeg, sox, Visual C++ Build Tools, cmake, 7zip, vscode, ollama
- Offers interactive prompts and an -AutoInstall switch to run non-interactively where supported
- Writes a short summary to `notes.md` and `sessions.md` in the setup folder

Usage:
  Open PowerShell as Administrator to allow system installs and run:
    .\env-installer.ps1 [-AutoInstall]

This script aims to be safe: it will not install system-wide tools without confirmation unless -AutoInstall is provided.
-->

param(
    [switch]$AutoInstall
)

function Test-Cmd([string]$name) {
    return (Get-Command $name -ErrorAction SilentlyContinue) -ne $null
}

function Prompt-YesNo($msg, [bool]$defaultYes=$true) {
    if ($AutoInstall) { return $true }
    $def = if ($defaultYes) { 'Y/n' } else { 'y/N' }
    $r = Read-Host "$msg ($def)"
    if ($r -eq '') { return $defaultYes }
    return $r.ToLower().StartsWith('y')
}

# Define components and preferred installers
$components = @{
    git = @{check='git'; winget='Git.Git'; choco='git'; scoop='git'}
    gitlfs = @{check='git-lfs'; winget='Git.GitLFS'; choco='git-lfs'; scoop='git-lfs'}
    miniconda = @{check='conda'; winget='Anaconda.Miniconda3'; choco='miniconda3'}
    python = @{check='python'; winget='Python.Python.3'; choco='python'}
    node = @{check='node'; winget='OpenJS.NodeJS.LTS'; choco='nodejs-lts'; scoop='nodejs'}
    ffmpeg = @{check='ffmpeg'; winget='Gyan.FFmpeg'; choco='ffmpeg'; scoop='ffmpeg'}
    sox = @{check='sox'; winget='sox.sox'; choco='sox'; scoop='sox'}
    vscode = @{check='code'; winget='Microsoft.VisualStudioCode'; choco='vscode'}
    cmake = @{check='cmake'; winget='Kitware.CMake'; choco='cmake'}
    sevenzip = @{check='7z'; winget='7zip.7zip'; choco='7zip'}
    ollama = @{check='ollama'; winget='Ollama.Ollama'; scoop='ollama'}
}

Write-Host "Checking existing tools..."
foreach ($k in $components.Keys) {
    $c = $components[$k]
    $present = Test-Cmd $c.check
    Write-Host ("- {0}: {1}" -f $k, (if ($present) { 'OK' } else { 'MISSING' }))
}

# Detect package managers
$hasWinget = Test-Cmd winget
$hasChoco = Test-Cmd choco
$hasScoop = Test-Cmd scoop
Write-Host "Package managers found: winget=$hasWinget choco=$hasChoco scoop=$hasScoop"

function Install-WithWinget($id) {
    Write-Host "winget install $id"
    winget install --id $id -e --silent
}
function Install-WithChoco($name) {
    Write-Host "choco install $name"
    choco install $name -y
}
function Install-WithScoop($name) {
    Write-Host "scoop install $name"
    scoop install $name
}

# Installation loop
foreach ($k in $components.Keys) {
    $c = $components[$k]
    $isPresent = Test-Cmd $c.check
    if ($isPresent) { continue }

    Write-Host "Component missing: $k"
    $installed = $false

    if ($hasWinget -and $c.winget) {
        if (Prompt-YesNo("Install $k with winget ($($c.winget))?")) {
            try { Install-WithWinget $c.winget; $installed = Test-Cmd $c.check } catch { Write-Host "winget failed: $_" }
        }
    }

    if (-not $installed -and $hasChoco -and $c.choco) {
        if (Prompt-YesNo("Install $k with choco ($($c.choco))?")) {
            try { Install-WithChoco $c.choco; $installed = Test-Cmd $c.check } catch { Write-Host "choco failed: $_" }
        }
    }

    if (-not $installed -and $hasScoop -and $c.scoop) {
        if (Prompt-YesNo("Install $k with scoop ($($c.scoop))?")) {
            try { Install-WithScoop $c.scoop; $installed = Test-Cmd $c.check } catch { Write-Host "scoop failed: $_" }
        }
    }

    if (-not $installed) { Write-Host "Skipped $k (no installer or declined)" }
}

# Update notes and sessions
$setupFolder = Split-Path -Parent $MyInvocation.MyCommand.Definition
$notes = Join-Path $setupFolder 'notes.md'
$sessions = Join-Path $setupFolder 'sessions.md'
$now = Get-Date -Format o
$summary = "[$now] env-installer run"
Add-Content -Path $notes -Value "`n- $summary"
Add-Content -Path $sessions -Value "`n- $summary"

Write-Host "Done. Open a new shell after installations to pick up PATH changes."

# End of env-installer.ps1
