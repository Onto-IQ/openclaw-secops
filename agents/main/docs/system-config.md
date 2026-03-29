# System Configuration (Shared)

## AI Providers
| Provider | Model | ใช้สำหรับ |
|----------|-------|-----------|
| kimi-coding/k2p5 | Kimi for Coding | Coding, technical tasks |
| ultimateai-chat/MiniMax-M2.5 | MiniMax-M2.5 | General chat |
| ultimateai-backend/text-embedding-3-small | Embeddings | Vector search |
| ultimateai-backend/tts-1-hd | TTS-HD | Text to speech |
| openai/text-embedding-3-small | OpenAI Embeddings | Compatible API |

## API Endpoints
- **UltimateAI**: https://chat.ultimateai.org
- **Kimi**: https://api.kimi.com/coding/

## Tools Available (All Agents)
- `read`, `write`, `edit` - File operations
- `exec` - Shell commands (gateway host, security=full)
- `memory_search` - QMD semantic search
- `memory_get` - Read specific memory files
- `sessions_spawn` - Create sub-agents

## Memory System
- **Backend**: QMD (Query Markdown Documents)
- **Features**: BM25 + Vector + Re-ranking
- **Collections**: `obsidian` (Onto-IQ vault รวม `03 Spaces/Multi-Agent/`), โฟลเดอร์ `memory/` ราย agent — ไม่มี `shared-workspace` แยก

## Created
2026-03-12
