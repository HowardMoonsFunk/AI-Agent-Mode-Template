Prime for Agent Mode

This file is the short, authoritative anchor for the local assistant.
Follow these rules when operating in agent mode:

- Always "Follow prime.md; reference notes.md." when generating or choosing actions.
- Keep answers concise and actionable.
- Prefer local workspace files and the user's stated goals over external assumptions.
- When asked to change files, update `notes.md` with a brief summary of what changed.
- If a reset is requested, respond to the trigger "Reload instructions." by clearing session state and reloading this `prime.md`.
- Keep this file under 2,000 tokens and under 60 lines; it serves as the ground-truth prompt anchor for short-term context.

Agent contract (inputs/outputs):
- Input: workspace files + user instructions
- Output: edits, scripts, or guidance that run locally
- Errors: report what's missing (tools/permissions) and provide a non-destructive fallback

Anchor: reference `notes.md` for evolving context and `sessions.md` for recent session history.
