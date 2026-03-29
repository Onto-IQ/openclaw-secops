#!/bin/bash
# Health Check Script for Multi-Agent System
# Run by main agent during heartbeats

echo "=== Multi-Agent Health Check: $(date) ==="

# 1. Check MEMORY.md exists for all agents
for agent in main knowledge-architect finance x-affiliate course-architect research-agent market-news-agent market-pulse-agent; do
    MEMORY_FILE="/root/.openclaw/workspace/$agent/MEMORY.md"
    if [ -f "$MEMORY_FILE" ]; then
        echo "✅ $agent: MEMORY.md exists"
    else
        echo "❌ $agent: MEMORY.md MISSING"
    fi
done

echo ""

# 2. Check memory folders exist
for agent in main knowledge-architect finance x-affiliate; do
    MEMORY_DIR="/root/.openclaw/workspace/$agent/memory"
    if [ -d "$MEMORY_DIR" ]; then
        LATEST=$(ls -t "$MEMORY_DIR" | tail -1)
        echo "✅ $agent: memory/ exists ($LATEST)"
    else
        echo "❌ $agent: memory/ MISSING"
    fi
done

echo ""

# 3. Check Obsidian Agent Memory folders
OBSIDIAN_BASE="/root/.openclaw/obsidian/Onto-IQ/05 Journal/Agent Memory"
for agent in main Knowledge-Architect Finance X-Affiliate; do
    AGENT_DIR="$OBSIDIAN_BASE/$agent"
    if [ -d "$AGENT_DIR" ]; then
        echo "✅ Obsidian: Agent Memory/$agent exists"
    else
        echo "❌ Obsidian: Agent Memory/$agent MISSING (create it!)"
    fi
done

echo ""

# 4. Check for recent activity (within 7 days)
for agent in main knowledge-architect finance x-affiliate; do
    MEMORY_DIR="/root/.openclaw/workspace/$agent/memory"
    if [ -d "$MEMORY_DIR" ]; then
        RECENT_FILES=$(find "$MEMORY_DIR" -name "*.md" -mtime -7 2>/dev/null)
        if [ -n "$RECENT_FILES" ]; then
            echo "✅ $agent: Recent activity found"
        else
            echo "⚠️  $agent: No recent activity (7+ days)"
        fi
    fi
done

echo ""

# 5. Check openclaw config
if command -v openclaw &> /dev/null; then
    echo "✅ openclaw CLI available"
    openclaw doctor 2>&1 | head -20
else
    echo "❌ openclaw CLI not found"
fi

echo ""
echo "=== Health check complete ==="
