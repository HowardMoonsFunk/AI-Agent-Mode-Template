# Project Notes - Voice Cloning Studio

## Current Status
- **Last Session**: 2025-09-08 - Agent mode scaffolding implementation
- **Active Branch**: main
- **Environment**: Python 3.13, Node.js 22.19.0, PowerShell 5.1
- **VS Code Setup**: Complete with multi-model AI configuration

## Recent Decisions
- **2025-09-08**: Implemented comprehensive agent mode scaffolding
  - Created 4-file structure: prime.md, notes.md, sessions.md, copilot-instructions.md
  - Configured VS Code with language-specific formatters and AI model routing
  - Set up keybindings for quick file access and context management
  - Built PowerShell automation for environment checking and context reset

- **AI Model Strategy**: Multi-model approach implemented
  - GitHub Copilot (GPT-4o/mini): Fast iterations, inline suggestions
  - Continue.dev: Local models (Qwen, DeepSeek, Llama) for privacy
  - Claude 3.5 Sonnet: Architecture and complex reasoning tasks

## Architecture Decisions
- **Context Management**: Rolling file system prevents context bloat
  - prime.md: Static anchor principles (<2k tokens)
  - notes.md: Evolving project summary (this file)
  - sessions.md: Rolling log of last 20 sessions
  - Auto-save every 5 seconds to preserve changes

- **Development Workflow**: VS Code-centric with task automation
  - Tasks for environment validation, context reset, session logging
  - Keybindings for quick navigation between agent mode files
  - File nesting in explorer for better organization

## Technical Implementation
- **PowerShell Scripts**: Environment checker with winget integration
  - Fixed variable interpolation issues with ${var} syntax
  - Added comprehensive tool detection (git, conda, python, node, ffmpeg, etc.)
  - Automatic session logging to notes.md and sessions.md

- **VS Code Configuration**: Optimized for AI-assisted development
  - Language-specific formatters: Black (Python), Prettier (JS/TS)
  - Git auto-settings for seamless commits
  - Performance settings for large context handling

## TODO
- [ ] Create voice cloning ML pipeline architecture
- [ ] Implement RAG system for local models in memory/ folder
- [ ] Set up vector DB with Chroma/FAISS for context embeddings
- [ ] Configure Continue.dev extension for Qwen/DeepSeek integration
- [ ] Create Python requirements.txt for ML dependencies
- [ ] Design audio processing workflow with FFmpeg integration
- [ ] Implement automated testing pipeline
- [ ] Set up CI/CD with GitHub Actions

## Memory System (Planned)
- **Vector DB**: Chroma/FAISS for embedding storage
- **Embedding Model**: sentence-transformers/all-MiniLM-L6-v2
- **Context Retrieval**: RAG queries for local models via Continue.dev
- **File Indexing**: Automatic re-embedding when prime.md or notes.md change

## Performance Notes
- **Context Limits**: Keep individual sections under 500 tokens
- **Auto-Refresh**: Trigger every 5-10 AI interactions
- **Reset Triggers**: Ctrl+Alt+R for drift detection, task-based context reload
- **File Sizes**: Monitor prime.md (target <2k), notes.md (rolling summary), sessions.md (last 20)

## Integration Status
- ✅ VS Code settings, tasks, keybindings configured
- ✅ PowerShell environment checker implemented and debugged
- ✅ GitHub Copilot integration with custom instructions
- ✅ File structure and organization complete
- ⏳ Continue.dev extension setup (pending)
- ⏳ RAG system implementation (memory/ folder)
- ⏳ Vector DB embedding pipeline
- ⏳ Voice cloning ML pipeline design
