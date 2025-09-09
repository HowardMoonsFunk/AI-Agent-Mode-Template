# Voice Cloning Studio - AI Agent Mode

A sophisticated AI-assisted development environment for voice cloning projects, featuring multi-model AI integration, context-persistent workflows, and automated development tools.

## 🎯 Features

### Multi-Model AI Integration
- **GitHub Copilot (GPT-4o/mini)**: Fast inline suggestions and quick iterations
- **Claude 3.5 Sonnet**: Complex reasoning and architectural decisions
- **Local Models**: Privacy-focused development with Qwen, DeepSeek, Llama via Continue.dev
- **RAG System**: Vector database for intelligent context retrieval

### Context-Persistent Agent Mode
- **Prime Anchor**: `prime.md` - Core principles and standards (<2k tokens)
- **Evolution Notes**: `notes.md` - Rolling project summary and decisions
- **Session Logging**: `sessions.md` - Timestamped interaction history
- **Copilot Instructions**: `.github/copilot-instructions.md` - AI behavior rules

### Automated Development Workflow
- **Environment Validation**: PowerShell scripts for dependency checking
- **Context Management**: Auto-loading, reset triggers, drift detection
- **VS Code Integration**: Tasks, keybindings, and intelligent file organization
- **Git Workflow**: Optimized for agent mode file tracking and collaboration

## 🚀 Quick Start

### 1. Clone and Setup
```bash
# Clone the repository
git clone <your-repo-url>
cd voice-cloning-studio-f4

# Open in VS Code
code .
```

### 2. Initialize Environment
```bash
# Check and install dependencies (run as Administrator)
Ctrl+Shift+P → "Tasks: Run Task" → "Check Environment"

# Auto-install missing tools (optional)
Ctrl+Shift+P → "Tasks: Run Task" → "Auto-Install Environment"
```

### 3. Setup AI Agent Mode
```bash
# Files are already created, but to verify:
Ctrl+Shift+P → "Tasks: Run Task" → "Setup Agent Mode Files"

# Initialize RAG system for local models
Ctrl+Shift+P → "Tasks: Run Task" → "Install RAG Dependencies"
Ctrl+Shift+P → "Tasks: Run Task" → "Initialize RAG System"
```

### 4. Install Extensions
- GitHub Copilot (`ms-vscode.vscode-copilot`)
- Continue (`continue.continue`) 
- PowerShell (`ms-vscode.powershell`)
- Python (`ms-python.python`)

## 📁 Project Structure

```
voice-cloning-studio-f4/
├── .github/
│   └── copilot-instructions.md    # AI behavior rules
├── .vscode/
│   ├── settings.json              # Multi-model AI configuration
│   ├── tasks.json                 # Automation workflows
│   ├── keybindings.json           # Quick access shortcuts
│   └── ai_instructions.json       # Claude 3.5 configuration
├── memory/
│   ├── setup_rag.py              # Vector DB initialization
│   ├── requirements.txt          # RAG dependencies
│   ├── README.md                 # RAG system documentation
│   └── embeddings.db/            # Vector database (auto-created)
├── setup/
│   └── legacy-scripts/           # Legacy environment scripts
├── Voice-Cloning-Studio-Clone/
│   └── env-checker.ps1           # Environment validation
├── prime.md                      # Core principles anchor
├── notes.md                      # Project evolution notes
├── sessions.md                   # Session history log
├── Commands.md                   # Workflow reference guide
└── README.md                     # This file
```

## 🎮 Workflow Commands

### Daily Development
| Shortcut | Action | Purpose |
|----------|--------|---------|
| `Ctrl+Shift+P` | Open prime.md | Core principles |
| `Ctrl+Shift+N` | Open notes.md | Project notes |
| `Ctrl+Shift+S` | Open sessions.md | Session log |
| `Ctrl+Shift+E` | Environment check | Validate setup |
| `Ctrl+Alt+R` | Reset context | Clear AI drift |

### AI Model Access
| Shortcut | Model | Best For |
|----------|-------|----------|
| `Ctrl+Alt+1` | GitHub Copilot | Fast coding |
| `Ctrl+Alt+2` | Continue.dev | Local/privacy |
| `Ctrl+Alt+C` | Copilot generate | Quick assistance |
| `Ctrl+Alt+M` | Continue edit | Local assistance |

### Context Management
- **Auto-Load**: Context loads automatically on workspace open
- **Reset Triggers**: Use `Ctrl+Alt+R` when AI responses drift
- **Session Logging**: Automatically tracked in `sessions.md`
- **Notes Evolution**: Update `notes.md` for significant changes

## 🧠 AI Model Strategy

### Task-Based Model Selection
- **Architecture & Planning**: Claude 3.5 Sonnet (200k context, low drift)
- **Quick Fixes & Debugging**: GPT-4o (fast, 128k context)
- **Rapid Prototyping**: GPT-4o-mini (optimized speed/cost)
- **Privacy-Sensitive Code**: Local models (Qwen, DeepSeek, Llama)

### Context Preservation
- **Anchor System**: `prime.md` provides consistent principles
- **Rolling Notes**: `notes.md` evolves with project decisions
- **Session History**: `sessions.md` tracks recent interactions
- **RAG Enhancement**: Vector DB for intelligent context retrieval

## 🔧 Environment Dependencies

### Required Tools
- **Git**: Version control and LFS for large files
- **Python 3.13+**: ML pipeline and RAG system
- **Node.js 22.19.0+**: Frontend tooling
- **PowerShell 5.1+**: Windows automation
- **FFmpeg**: Audio processing
- **Winget**: Package management (Windows)

### Optional Tools
- **Conda/Miniconda**: Python environment management
- **SOX**: Advanced audio processing
- **Visual C++ Build Tools**: Compilation dependencies

### Auto-Detection
Run the environment checker to validate your setup:
```bash
.\Voice-Cloning-Studio-Clone\env-checker.ps1
```

## 🎛️ Configuration Details

### VS Code Settings
- **Language-specific formatters**: Black (Python), Prettier (JS/TS)
- **AI model routing**: Optimized for task types
- **File associations**: Markdown files with proper syntax
- **Performance tuning**: Large context handling, auto-save

### Git Integration
- **Smart commits**: Auto-staging for agent mode files
- **Auto-fetch**: Keep repository synchronized
- **File nesting**: Organized explorer view
- **LFS support**: Large model files

### PowerShell Scripts
- **Environment validation**: Detect installed tools
- **Auto-installation**: Winget-based dependency setup
- **Session logging**: Automated timestamp tracking
- **Context reset**: Clear drift and reload anchor

## 🔍 Troubleshooting

### Common Issues

**PowerShell Execution Policy**
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

**Missing Python Dependencies**
```bash
pip install -r memory/requirements.txt
```

**VS Code Extension Issues**
```bash
Ctrl+Shift+P → "Developer: Reload Window"
```

**Context Drift Detection**
- AI responses become inconsistent
- File references are outdated  
- Solutions ignore prime.md principles
- **Fix**: `Ctrl+Alt+R` or "Reset Context" task

### Performance Optimization
- **Context Limits**: Keep prime.md <2k tokens
- **File Sizes**: Monitor notes.md growth
- **Session Cleanup**: Archive old sessions.md entries
- **RAG Updates**: Re-embed when core files change

## 🤝 Contributing

### Development Workflow
1. Update `notes.md` with planned changes
2. Use appropriate AI model for task complexity
3. Document decisions in `notes.md`
4. Log session summary in `sessions.md`
5. Commit with descriptive messages

### Code Standards
- **Python**: Black formatter, type hints, docstrings
- **JavaScript/TypeScript**: Prettier, ESLint, 80% test coverage
- **PowerShell**: Proper error handling, help comments
- **Markdown**: Consistent formatting, clear structure

### AI Interaction Guidelines
- Reference `prime.md` principles in complex decisions
- Use task-appropriate models (speed vs. persistence)
- Trigger context reset when drift detected
- Update notes for architectural changes

## 📜 License

[License details to be added]

## 🆘 Support

### Documentation
- **Commands.md**: Complete workflow reference
- **memory/README.md**: RAG system documentation
- **sessions.md**: Historical interaction log

### Quick Reference
- **Context files**: prime.md (anchor), notes.md (evolution), sessions.md (history)
- **Reset command**: `Ctrl+Alt+R` for context drift
- **Model switching**: `Ctrl+Alt+1` (Copilot) / `Ctrl+Alt+2` (Continue)
- **File access**: `Ctrl+Shift+P/N/S` for quick navigation

---

*Voice Cloning Studio with AI Agent Mode - Intelligent development workflows for the future of audio AI.*
