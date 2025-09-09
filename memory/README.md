# RAG System for Voice Cloning Studio

## Overview
This folder contains the Retrieval-Augmented Generation (RAG) system for local AI models. It embeds project context files into a vector database for intelligent retrieval during AI interactions.

## Files
- `setup_rag.py` - Main script to initialize and populate the vector database
- `embeddings.db/` - Chroma vector database (created after running setup)
- `rag_metadata.json` - Metadata about embedded files and configuration
- `requirements.txt` - Python dependencies for RAG system

## Quick Setup

### 1. Install Dependencies
```bash
pip install chromadb sentence-transformers
```

### 2. Initialize RAG System
```bash
cd memory
python setup_rag.py
```

### 3. Test RAG Query
```bash
python setup_rag.py test
```

## Usage with Continue.dev

### Configuration
1. Install Continue.dev extension in VS Code
2. Configure Continue to use local models (Qwen 2.5 Coder, DeepSeek Coder, Llama 3.1)
3. Set up RAG retrieval to query `./memory/embeddings.db`

### Query Patterns
Use these prompt patterns with local models:

```
RAG query: How should I structure the voice cloning architecture?
RAG query: What are the current TODO items for this project?
RAG query: What coding standards should I follow for Python files?
```

## Embedded Content

### High Priority (Core Anchor)
- **prime.md sections**: Architecture, development standards, model usage strategy
- **copilot-instructions.md**: AI interaction rules and coding standards

### Medium Priority (Evolution Context)  
- **notes.md sections**: Current status, recent decisions, TODO items
- **Architecture decisions**: Technical implementation notes

### Auto-Update
Re-run `python setup_rag.py` whenever core files are updated:
- After modifying prime.md principles
- When adding significant notes to notes.md
- After changing AI interaction patterns

## Vector Database Details
- **Model**: sentence-transformers/all-MiniLM-L6-v2 (384 dimensions)
- **Backend**: Chroma DB (persistent storage)
- **Chunking**: By markdown sections (## headers)
- **Metadata**: Source file, section title, content type, priority level

## Performance Notes
- Embedding model is lightweight (~90MB) for fast local inference
- Query time: <100ms for 3-5 relevant chunks
- Storage: ~1-10MB for typical project context
- Update time: ~2-5 seconds to re-embed all files

## Troubleshooting

### Missing Dependencies
```bash
pip install chromadb sentence-transformers
```

### Permission Issues
```bash
# Windows
icacls memory /grant Users:F

# macOS/Linux  
chmod 755 memory/
```

### Query Not Working
1. Verify embeddings.db exists: `ls embeddings.db/`
2. Check metadata: `cat rag_metadata.json`
3. Re-run setup: `python setup_rag.py`

## Integration with AI Models

### Local Models (Continue.dev)
- Query embedded context before generating responses
- Use retrieved chunks to inform architectural decisions
- Maintain consistency with prime.md principles

### Cloud Models (Fallback)
- Use when local models need additional context
- RAG chunks can supplement limited context windows
- Particularly useful for Claude 3.5 Sonnet's 200k window

---

*This RAG system is part of the Voice Cloning Studio Agent Mode. Keep embeddings updated as project context evolves.*
