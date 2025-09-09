# Voice-Cloning-Studio-Clone

This workspace is a staging area to clone and work on the Voice-Cloning-Studio repository from:

https://github.com/HowardMoonsFunk/Voice-Cloning-Studio.git

Instructions:

1. Ensure Git is installed on your system.
2. Open a terminal and run `git clone <repo-url> .` inside this folder to clone the repository into this workspace.
3. Open this folder in VS Code to begin development.

Notes:
- This folder currently contains only workspace scaffolding. The repository is not cloned yet.

## Quick setup script

A helper PowerShell script `clone-repo.ps1` is included in this folder. It will check for Git, attempt to install it using `winget` if available (may require Administrator rights), and clone the repository into this workspace.

Run from PowerShell in this folder (open as Administrator if you want the script to try an automatic Git install):

```powershell
cd <path-to-this-folder>
.\clone-repo.ps1
```

If automatic installation isn't possible, install Git manually from https://git-scm.com and re-run the script.
