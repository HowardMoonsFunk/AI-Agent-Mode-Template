<#
env-checker.ps1

A comprehensive environment checker and winget installer prompt for a fresh Windows machine.

Features:
- Detects presence of: git, conda, python, node, ffmpeg, sox, git-lfs, winget, Visual C++ build tools, NVIDIA tools
- Offers to install missing tools via winget (interactive prompt)
- Produces a final report and writes a short summary to `..\setup\notes.md` and `..\setup\sessions.md`

Usage:
  Open PowerShell as Administrator to allow winget installs and run:
    .\env-checker.ps1 -AutoInstall:$false

Parameters:
  -AutoInstall: if $true, automatically install missing components without prompting (use with care)
#>

param(
    [switch]$AutoInstall
)

function Test-Cmd([string]$name) {
    return (Get-Command $name -ErrorAction SilentlyContinue) -ne $null
}

$checks = @{
    git = @{exe='git'; found=$false; winget='Git.Git'}
    winget = @{exe='winget'; found=$false}
    conda = @{exe='conda'; found=$false; winget='Anaconda.Miniconda3'}
    python = @{exe='python'; found=$false}
    node = @{exe='node'; found=$false; winget='OpenJS.NodeJS.LTS'}
    ffmpeg = @{exe='ffmpeg'; found=$false; winget='Gyan.FFmpeg'}
    sox = @{exe='sox'; found=$false; winget='sox.sox'}
    gitlfs = @{exe='git-lfs'; found=$false; winget='Git.GitLFS'}
}

Write-Host "Detecting installed tools..."
foreach ($k in $checks.Keys) {
    $checks[$k].found = Test-Cmd $checks[$k].exe
}

# Additional check: Visual C++ build tools presence (MSBuild or cl.exe)
$msvc = @{name='VisualCppBuildTools'; found = Test-Cmd 'cl'}

# NVIDIA check
$nvidia = @{name='nvidia-smi'; found = Test-Cmd 'nvidia-smi'; info=$null}
if ($nvidia.found) {
    try { $nvidia.info = & nvidia-smi 2>&1 }
    catch { $nvidia.info = "Failed to run nvidia-smi" }
}

# Print report
Write-Host "\nEnvironment report:\n"
foreach ($k in $checks.Keys) {
    $s = $checks[$k]
    $status = if ($s.found) { 'OK' } else { 'MISSING' }
    Write-Host "- $k : $status"
}
Write-Host "- Visual C++ Build Tools (cl) :" + ($(if ($msvc.found) { 'OK' } else { 'MISSING' }))
Write-Host "- NVIDIA nvidia-smi :" + ($(if ($nvidia.found) { 'OK' } else { 'MISSING' }))

# Install prompt function
function Install-IfMissing([string]$key) {
    $entry = $checks[$key]
    if ($null -eq $entry) { return }
    if ($entry.found) { return }
    if (-not (Test-Cmd winget)) { Write-Host "winget not available; cannot auto-install $key"; return }

    $id = $entry.winget
    if (-not $id) { Write-Host "No winget id available for $key"; return }

    if ($AutoInstall) {
        $do = $true
    } else {
        $r = Read-Host "Install $key via winget (id: $id)? (Y/n)"
        $do = ($r -eq '' -or $r.ToLower().StartsWith('y'))
    }
    if ($do) {
        Write-Host "Installing $key... (winget id: $id)"
        try {
            winget install --id $id -e --silent
            Start-Sleep -Seconds 2
            $checks[$key].found = Test-Cmd $entry.exe
            Write-Host "$key install result: " + (if ($checks[$key].found) { 'OK' } else { 'FAILED' })
        } catch {
            Write-Host "winget install failed for ${key}: $($_)"
        }
    }
}

# If winget missing, offer to install winget via package provider guidance
if (-not (Test-Cmd winget)) {
    Write-Host "winget not found. You can install winget via Microsoft Store or from https://aka.ms/getwinget"
}

# Offer installs in an order
$installOrder = @('git','conda','python','node','ffmpeg','sox','gitlfs')
foreach ($k in $installOrder) { Install-IfMissing $k }

# Git LFS setup if installed
if ($checks.gitlfs.found) {
    Write-Host "Initializing git-lfs (git lfs install)..."
    try { git lfs install } catch { Write-Host "git lfs install failed: ${key}: $($_)" }
}

# Write summary to notes.md and sessions.md
$root = Split-Path -Parent $MyInvocation.MyCommand.Definition
$setupFolder = Join-Path $root '..\setup'
$notes = Join-Path $setupFolder 'notes.md'
$sessions = Join-Path $setupFolder 'sessions.md'

$now = Get-Date -Format o
$summary = "[$now] env-checker: " + ([string]::Join(', ', ($checks.GetEnumerator() | ForEach-Object { $_.Key + ':' + ($(if ($_.Value.found) { 'OK' } else { 'MISSING' })) })))

try {
    Add-Content -Path $notes -Value "`n- $summary"
    Add-Content -Path $sessions -Value "`n- $summary"
    Write-Host "Wrote summary to notes.md and sessions.md"
} catch {
    Write-Host "Failed to write session notes: $($_)"
}

Write-Host "\nDone. Review the report above. Re-open a new PowerShell after any PATH changes to pick up updates."
