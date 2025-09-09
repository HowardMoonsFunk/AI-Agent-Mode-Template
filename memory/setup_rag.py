#!/usr/bin/env python3
"""
RAG Setup for Local Models (Qwen 2.5 Coder, DeepSeek Coder, Llama 3.1)
Embeds prime.md + notes.md into vector DB for Continue.dev integration

Usage:
    cd memory
    python setup_rag.py
    
Requirements:
    pip install chromadb sentence-transformers
"""

import json
import os
from pathlib import Path
import sys

try:
    import chromadb
    from sentence_transformers import SentenceTransformer
except ImportError as e:
    print(f"❌ Missing dependencies: {e}")
    print("Install with: pip install chromadb sentence-transformers")
    sys.exit(1)

def setup_rag_system():
    """Initialize vector DB with project context files"""
    
    print("🔧 Initializing RAG system for Voice Cloning Studio...")
    
    # Initialize Chroma DB
    client = chromadb.PersistentClient(path="./embeddings.db")
    
    # Clear existing collection and recreate
    try:
        client.delete_collection("agent_context")
        print("🗑️ Cleared existing embeddings")
    except:
        pass
    
    collection = client.get_or_create_collection("agent_context")
    
    # Load embedding model (lightweight for local use)
    print("📥 Loading embedding model...")
    model = SentenceTransformer('all-MiniLM-L6-v2')
    
    # Embed prime.md (core anchor)
    prime_path = Path("../prime.md")
    if prime_path.exists():
        print("📝 Embedding prime.md...")
        with open(prime_path, "r", encoding="utf-8") as f:
            prime_content = f.read()
        
        # Split prime.md into logical sections
        sections = prime_content.split('\n## ')
        for i, section in enumerate(sections):
            if section.strip():
                section_title = section.split('\n')[0].replace('#', '').strip()
                section_embedding = model.encode([section])
                collection.add(
                    documents=[section],
                    embeddings=section_embedding.tolist(),
                    metadatas=[{
                        "source": "prime.md", 
                        "type": "anchor", 
                        "section": section_title,
                        "priority": "high"
                    }],
                    ids=[f"prime_section_{i}"]
                )
        print(f"✅ Embedded {len(sections)} sections from prime.md")
    else:
        print("⚠️ prime.md not found")
    
    # Embed notes.md (evolution context)
    notes_path = Path("../notes.md")
    if notes_path.exists():
        print("📝 Embedding notes.md...")
        with open(notes_path, "r", encoding="utf-8") as f:
            notes_content = f.read()
        
        # Split notes by sections (## headers)
        sections = notes_content.split('\n## ')
        for i, section in enumerate(sections):
            if section.strip():
                section_title = section.split('\n')[0].replace('#', '').strip()
                section_embedding = model.encode([section])
                collection.add(
                    documents=[section],
                    embeddings=section_embedding.tolist(),
                    metadatas=[{
                        "source": "notes.md", 
                        "type": "evolution", 
                        "section": section_title,
                        "priority": "medium"
                    }],
                    ids=[f"notes_section_{i}"]
                )
        print(f"✅ Embedded {len(sections)} sections from notes.md")
    else:
        print("⚠️ notes.md not found")
    
    # Embed copilot instructions
    copilot_path = Path("../.github/copilot-instructions.md")
    if copilot_path.exists():
        print("📝 Embedding copilot instructions...")
        with open(copilot_path, "r", encoding="utf-8") as f:
            copilot_content = f.read()
        
        copilot_embedding = model.encode([copilot_content])
        collection.add(
            documents=[copilot_content],
            embeddings=copilot_embedding.tolist(),
            metadatas=[{
                "source": "copilot-instructions.md", 
                "type": "instructions", 
                "priority": "high"
            }],
            ids=["copilot_instructions"]
        )
        print("✅ Embedded copilot instructions")
    
    # Create metadata summary
    metadata = {
        "created": "2025-09-08",
        "model": "all-MiniLM-L6-v2",
        "files_embedded": [
            "prime.md" if prime_path.exists() else None,
            "notes.md" if notes_path.exists() else None,
            "copilot-instructions.md" if copilot_path.exists() else None
        ],
        "collection_name": "agent_context",
        "usage": "Query this DB from Continue.dev for context-aware local AI models"
    }
    
    with open("rag_metadata.json", "w") as f:
        json.dump(metadata, f, indent=2)
    
    print("\n✅ RAG system initialized successfully!")
    print("📊 Collection stats:")
    print(f"   - Total documents: {collection.count()}")
    print(f"   - Vector DB path: ./embeddings.db")
    print(f"   - Metadata file: ./rag_metadata.json")
    print("\n🔗 Next steps:")
    print("   1. Install Continue.dev extension in VS Code")
    print("   2. Configure Continue to query this vector DB")
    print("   3. Use 'RAG query: [your question]' prompts with local models")

def query_test(query_text="voice cloning architecture"):
    """Test the RAG system with a sample query"""
    
    print(f"\n🔍 Testing RAG query: '{query_text}'")
    
    try:
        client = chromadb.PersistentClient(path="./embeddings.db")
        collection = client.get_collection("agent_context")
        model = SentenceTransformer('all-MiniLM-L6-v2')
        
        # Encode query
        query_embedding = model.encode([query_text])
        
        # Search for relevant chunks
        results = collection.query(
            query_embeddings=query_embedding.tolist(),
            n_results=3
        )
        
        print("📋 Top 3 relevant chunks:")
        for i, (doc, metadata) in enumerate(zip(results['documents'][0], results['metadatas'][0])):
            print(f"\n{i+1}. Source: {metadata['source']} ({metadata['type']})")
            print(f"   Section: {metadata.get('section', 'N/A')}")
            print(f"   Content: {doc[:200]}...")
        
    except Exception as e:
        print(f"❌ Query test failed: {e}")

if __name__ == "__main__":
    if len(sys.argv) > 1 and sys.argv[1] == "test":
        query_test()
    else:
        setup_rag_system()
        
        # Optional: Run a test query
        print("\n" + "="*50)
        query_test()
