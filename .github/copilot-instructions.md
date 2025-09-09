# Voice Cloning Studio - AI Agent Mode Instructions

## Core Rules
- Follow prime.md principles for all decisions
- Reference notes.md for project evolution context
- Append summaries to sessions.md after significant changes
- Use language-specific model preferences: Python→DeepSeek, JS/TS→GPT, General→Claude

## Context Management
- Keep responses under 2k tokens for GPT-4o-mini speed
- Trigger reset with "Reload prime.md" if drift detected
- Auto-summarize after 5-10 interactions to prevent context bloat

## Coding Standards
- TypeScript for new files in this project
- Follow DRY principles; refactor duplicates immediately
- Use ESLint with Airbnb rules
- Test coverage aim: 80% with Jest

## File Structure Awareness
- `.vscode/settings.json`: Language-specific formatters and AI model configs
- `.vscode/tasks.json`: Automation for environment checks and context management
- `.vscode/keybindings.json`: Quick access shortcuts for agent mode workflow
- `memory/`: Vector DB and RAG system for local models

## Response Patterns
- Always acknowledge prime.md principles at start of complex tasks
- Reference relevant sections from notes.md when making architectural decisions
- Suggest updates to notes.md when implementing new features or fixing bugs
- Use appropriate AI model based on task complexity and privacy requirements

## Reset Triggers
- If responses become inconsistent or miss context: "Reset: Reload prime.md"
- If file references are outdated: "Refresh: Load current notes.md and sessions.md"
- If model seems confused: Use VS Code "Reset Context" task (Ctrl+Alt+R)
