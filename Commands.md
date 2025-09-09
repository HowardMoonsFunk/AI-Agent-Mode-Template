# Voice Cloning Studio - Agent Mode Commands

## 🚀 Quick Setup (Run Once)

### 1. Initialize Agent Mode Scaffolding
```bash
# Via VS Code Command Palette
Ctrl+Shift+P → "Tasks: Run Task" → "Setup Agent Mode Files"

# Manual creation (if task fails)
# Creates: prime.md, notes.md, sessions.md, .github/copilot-instructions.md
```

### 2. Setup Local Models RAG System
```bash
# Navigate to memory folder and initialize vector DB
cd memory
python setup_rag.py

# Expected output: "✅ RAG system initialized with prime.md + notes.md embeddings"
```

### 3. Install Required Extensions
```bash
# Open Extensions panel
Ctrl+Shift+X

# Install these extensions:
- GitHub Copilot (ms-vscode.vscode-copilot)
- Continue (continue.continue)
- PowerShell (ms-vscode.powershell)
- Python (ms-python.python)
- Black Formatter (ms-python.black-formatter)
- Prettier (esbenp.prettier-vscode)
```

## 📁 Daily Workflow Commands

### Session Management
```bash
# Auto-load context (runs automatically on workspace open)
Ctrl+Shift+P → "Tasks: Run Task" → "Auto-Load Context"

# Manual session start
Ctrl+Shift+P → "Tasks: Run Task" → "Update Sessions Log"

# View current project status
Ctrl+Shift+P → "Tasks: Run Task" → "Summarize Notes"
```

### Quick File Access (Custom Keybindings)
```bash
Ctrl+Shift+P → Open prime.md      # Core principles anchor
Ctrl+Shift+N → Open notes.md      # Project evolution notes  
Ctrl+Shift+S → Open sessions.md   # Rolling session log
Ctrl+Shift+E → Run env-checker.ps1 # Environment validation
```

### Context Management
```bash
# Reset context when drift detected
Ctrl+Alt+R → Reload window + clear context

# Manual context reset
Ctrl+Shift+P → "Tasks: Run Task" → "Reset Context"

# Refresh current context
Ctrl+Shift+P → "Tasks: Run Task" → "Summarize Notes"
```

### AI Model Switching
```bash
# GitHub Copilot (GPT-4o/mini) - Fast iterations
Ctrl+Alt+1 → Toggle GitHub Copilot
Ctrl+Alt+C → Generate with Copilot

# Continue.dev (Local models) - Privacy mode
Ctrl+Alt+2 → Focus Continue.dev panel
Ctrl+Alt+M → Quick edit with local model

# Manual model selection
Ctrl+Shift+P → "GitHub Copilot: Change Completions Model"
```

## 🔧 Environment Commands

### Environment Validation
```bash
# Check all dependencies (safe mode)
Ctrl+Shift+E 
# OR
Ctrl+Shift+P → "Tasks: Run Task" → "Check Environment"

# Auto-install missing tools (requires admin)
Ctrl+Shift+P → "Tasks: Run Task" → "Auto-Install Environment"
```

### Python Environment
```bash
# Activate Python environment (if using conda/venv)
# Manual terminal commands:
conda activate voice-cloning-env
# OR
.\.venv\Scripts\activate

# Install Python packages
pip install -r requirements.txt
```

## 📝 Model-Specific Usage Patterns

### GPT-4o/mini (via GitHub Copilot)
```bash
# Optimized prompts (keep <2k tokens for speed)
"Follow prime.md; reference notes.md. [specific request]"

# Reset when context drifts
"Refresh from prime.md and recent notes.md summary."

# Best for: Quick fixes, debugging, simple tasks
```

### Claude 3.5 Sonnet (via API/Continue)
```bash
# Use full 200k context window
"Load ai_instructions.json context. [complex request]"

# Reset trigger
"Reload instructions and anchor to prime.md principles."

# Best for: Architecture decisions, code reviews, complex reasoning
```

### Local Models (via Continue.dev)
```bash
# RAG-enhanced prompts
"RAG query: retrieve relevant context from prime.md + notes.md embeddings"

# Reset local context
"Re-index memory/ folder and clear Continue cache"
Ctrl+Shift+P → "Continue: Clear Cache"

# Best for: Privacy-sensitive code, offline development
```

## 🔄 Maintenance Commands

### Context Cleanup
```bash
# Truncate sessions.md to last 20 entries
Ctrl+Shift+P → "Tasks: Run Task" → "Cleanup Sessions Log"

# Archive old notes (manual)
# Move old sections from notes.md to archive/notes-YYYY-MM.md
```

### RAG System Maintenance
```bash
# Re-embed updated files
cd memory
python setup_rag.py

# Clear vector DB (fresh start)
rm embeddings.db
python setup_rag.py
```

### Git Workflow
```bash
# Stage agent mode files
Ctrl+Shift+G A → Stage changes

# Commit with context
Ctrl+Shift+G C → Commit
# Message: "Update agent context: [brief summary]"

# Push updates  
Ctrl+Shift+G P → Push to remote
```

## 🎯 Task-Specific Workflows

### Starting New Feature
```bash
1. Ctrl+Shift+P → "Tasks: Run Task" → "Auto-Load Context"
2. Ctrl+Shift+N → Add feature notes to notes.md
3. Use appropriate AI model:
   - Planning: Claude (Ctrl+Alt+2)
   - Implementation: Copilot (Ctrl+Alt+1) 
   - Testing: Local models for privacy
```

### Debugging Session
```bash
1. Ctrl+Shift+E → Validate environment
2. Ctrl+Alt+C → Quick Copilot debug assistance
3. If complex: Ctrl+Alt+2 → Use Continue.dev with RAG context
4. Document solution in notes.md
```

### Code Review
```bash
1. Ctrl+Alt+2 → Open Continue.dev (Claude preferred)
2. "Load ai_instructions.json. Review this code against prime.md standards"
3. Document review findings in notes.md
4. Ctrl+Shift+S → Log review in sessions.md
```

### Context Drift Recovery
```bash
1. Ctrl+Alt+R → Reload window (nuclear reset)
2. Ctrl+Shift+P → "Tasks: Run Task" → "Reset Context"
3. Manually re-prompt: "Load prime.md and summarize notes.md"
4. Continue with fresh context
```

## 🔍 Troubleshooting Commands

### VS Code Issues
```bash
# Reload window
Ctrl+Alt+R

# Reset all VS Code settings (caution!)
Ctrl+Shift+P → "Developer: Reset Settings"

# Check extension status
Ctrl+Shift+P → "Extensions: Show Installed Extensions"
```

### PowerShell Issues
```bash
# Fix execution policy (run as admin)
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser

# Reload PowerShell profile
. $PROFILE

# Check PowerShell version
$PSVersionTable
```

### Python/Environment Issues
```bash
# Check Python path
where python
python --version

# Recreate virtual environment
python -m venv .venv
.\.venv\Scripts\activate
pip install -r requirements.txt
```

## 📊 Monitoring & Analytics

### Context Usage Tracking
```bash
# Check file sizes (context bloat detection)
Get-ChildItem *.md | Format-Table Name, Length

# Word count in key files
(Get-Content prime.md | Measure-Object -Word).Words
(Get-Content notes.md | Measure-Object -Word).Words
```

### Performance Monitoring
```bash
# Check VS Code performance
Ctrl+Shift+P → "Developer: Open Process Explorer"

# Monitor extension CPU usage
Ctrl+Shift+P → "Developer: Show Running Extensions"
```

---

## 📋 Quick Reference Card

| Action | Shortcut | Purpose |
|--------|----------|---------|
| `Ctrl+Shift+P` | Open prime.md | Core principles |
| `Ctrl+Shift+N` | Open notes.md | Project evolution |
| `Ctrl+Shift+S` | Open sessions.md | Session log |
| `Ctrl+Shift+E` | Environment check | Validate setup |
| `Ctrl+Alt+R` | Reset context | Clear drift |
| `Ctrl+Alt+1` | Copilot mode | Fast AI (GPT) |
| `Ctrl+Alt+2` | Continue mode | Local AI |
| `Ctrl+Alt+C` | Copilot generate | Quick assistance |
| `Ctrl+Alt+M` | Continue edit | Local assistance |

---

*This commands reference is part of the Voice Cloning Studio Agent Mode system. Keep this file updated as workflows evolve.*
