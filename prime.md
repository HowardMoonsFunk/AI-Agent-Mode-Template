# Core Project Principles - Voice Cloning Studio Agent Mode

## Architecture
- **Project Type**: Voice cloning studio with AI-assisted development
- **Multi-Model Strategy**: Claude 3.5 Sonnet (persistence), GPT-4o (speed), Local models (privacy)
- **Context System**: prime.md (anchor) → notes.md (evolution) → sessions.md (rolling log)

## Development Standards
- **Languages**: Python for ML/audio processing, TypeScript for UI, PowerShell for automation
- **AI Integration**: GitHub Copilot for inline, Continue.dev for local models, Claude for architecture
- **Code Quality**: Black formatter (Python), Prettier (JS/TS), auto-save every 5s

## Context Management Protocol
1. **Session Start**: Load prime.md + summarize recent notes.md (last 10 entries)
2. **Drift Detection**: If output inconsistent → Reset Context task (Ctrl+Alt+R)
3. **Auto-Refresh**: Every 5-10 interactions → append summary to notes.md
4. **File Limits**: Keep prime.md <2k tokens, notes.md rolling summary, sessions.md last 20 entries

## Model Usage Strategy
- **Claude 3.5 Sonnet**: Architecture decisions, complex reasoning, code reviews (200k context)
- **GPT-4o**: Fast iterations, debugging, quick fixes (128k context, 0.3s TTFT)
- **GPT-4o-mini**: Rapid prototyping, simple tasks (optimized for speed/cost)
- **Local Models**: Privacy-sensitive code, offline development, RAG-enhanced context

## Environment Setup
- **Python**: 3.13+ with conda/venv for ML dependencies
- **Node.js**: 22.19.0+ for frontend tooling
- **PowerShell**: 5.1+ for Windows automation scripts
- **VS Code**: Latest with agent mode extensions (Copilot, Continue, PowerShell)

## File Organization
- **Core Files**: prime.md, notes.md, sessions.md (git-tracked, auto-synced)
- **Config**: .vscode/ folder (settings, tasks, keybindings for agent mode)
- **Memory**: memory/ folder (vector DB, embeddings for local models)
- **Scripts**: PowerShell automation (env-checker.ps1, setup scripts)

## Reset Triggers
- Context drift detected: "Reset: Reload prime.md and clear prior context"
- New session: Auto-load via VS Code workspace
- File conflicts: Use Continue.dev to re-index memory/ folder
- Performance issues: Reload window (Ctrl+Alt+R) and restart tasks

## Quality Gates
- **Code**: All functions documented, type hints for Python, ESLint passing
- **AI Context**: prime.md stays under 2k tokens, notes.md sections < 500 tokens each
- **Performance**: Sub-second AI responses for simple tasks, <5s for complex
- **Portability**: All configs work across Windows/macOS/Linux, no hardcoded paths
