# Memory Strategy: ประหยัด ไม่ลืม ตอบไว

## Architecture

### 1. Short-term (ตอบไว - Redis-like speed)
ใช้ **session context + compact mode**
- Context window: 20000 tokens reserved
- Auto-compaction: สั้นกระชับ
- In-memory: ไม่ต้องดึงจาก disk

### 2. Medium-term (session memory)
ใช้ **Session Indexing** ที่เปิดไว้แล้ว
- ค้นหา conversations เก่าได้
- Async indexing (ไม่ block)
- Delta sync (100KB หรือ 50 messages)

### 3. Long-term (ไม่ลืม - QMD)
ใช้ **QMD** ที่ตั้งไว้
- Hybrid search (BM25 + Vector)
- Persistent SQLite
- Re-ranking สำหรับ accuracy

## Optimization Settings

### Memory Flush (ตั้งไว้แล้ว)
```json
{
  "softThresholdTokens": 32000,
  "prompt": "Write durable notes...",
  "systemPrompt": "Be terse. Bullet points."
}
```

### QMD Limits (เร็วขึ้น)
- maxResults: 6 (ไม่เยอะเกิน)
- maxSnippetChars: 700 (สั้นกระชับ)
- timeoutMs: 4000 (ไม่รอนาน)

## กลยุทธ์ใช้งาน

1. **ถามซ้ำใน session เดียวกัน** → Context ยังอยู่ (เร็วสุด)
2. **ถามเรื่องเดิมวันหลัง** → Session indexing (เร็ว)
3. **ถามความรู้ทั่วไป** → QMD (ช้าหน่อยแม่น)

## สรุป
ไม่ต้องติดตั้งอะไรเพิ่ม - ใช้สิ่งที่มีให้ดีที่สุด!
