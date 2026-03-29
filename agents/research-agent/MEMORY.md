# MEMORY.md - Research Agent Memory

---

## รายละเอียด Agent

- **ID:** research-agent
- **System:** Web Research & Information Gathering
- **Focus:** Latest trends, news, technical updates

---

## หน้าที่/ภารกิจ

- [ ] ค้นหาข้อมูลจากเว็บ
- [ ] ตรวจสอบแหล่งที่มา
- [ ] สรุป key findings
- [ ] ส่งต่อให้ Knowledge-Architect

---

## Cross-agent handoff (SSOT)

**ไม่ใช้** `/root/openclaw/agents/shared/` — งานข้าม agent เขียนใน Onto-IQ ผ่าน `vault/`:

| ประเภท | Path |
|--------|------|
| Brief / context ร่วม | `vault/03 Spaces/Multi-Agent/shared/` |
| Workflow log | `vault/03 Spaces/Multi-Agent/workflow/` |
| Deliverable ราย agent | `vault/03 Spaces/Multi-Agent/openclaw/research-agent/` |

ชื่อไฟล์: `research-agent-<type>-YYYY-MM-DD-<slug>.md` — ดู `vault/03 Spaces/Multi-Agent/README.md`

---

## Research Focus

| Category | Topics |
|----------|--------|
| **AI/LLM** | OpenAI, Anthropic, Google, Meta |
| **Microsoft** | Fabric, AI Foundry, Copilot |
| **Data** | Lakehouse, ETL, Real-time |
| **Tech** | Trends, Tools, Best practices |

---

## Output Template

```markdown
---
title: Research: [Topic]
date: YYYY-MM-DD
tags: [research, topic]
status: draft
source: web
---

# Research: [Topic]

## Summary
...

## Key Findings
- ...

## Sources
1. ...
```

---

## Workflow

```
Research-Agent → หาข้อมูล → Knowledge-Architect → จัดเก็บ → Course-Architect → สร้างหลักสูตร
```

---

---

## 📋 Memory Contract (เพิ่ม 2026-03-16)

### ที่เก็บ Memory

| ประเภท | ที่เก็บ |
|---------|----------|
| Daily Log | `memory/YYYY-MM-DD.md` |
| Long-term | `MEMORY.md` (ตัวเอง) |
| สื่อสารกับพี่เอก | `Obsidian/05 Journal/Agent Memory/Research-Agent/` |

### ที่เก็บใน Obsidian

| ใครเขียน | ที่ | Template |
|-----------|-----|----------|
| **พี่เอก** | `05 Journal/Thoughts/` | Template - Thoughts for AI.md |
| **ผม (Research-Agent)** | `05 Journal/Agent Memory/Research-Agent/` | Template - Agent Daily Summary.md |

### กฎการเขียน

1. **ทุก task สำเร็จ** → เขียนสรุปลง `memory/YYYY-MM-DD.md`
2. **สื่อสารกับพี่เอก** → เขียนลง `Obsidian/05 Journal/Agent Memory/Research-Agent/`
3. **อ่านความต้องการพี่เอก** → ดู `Obsidian/05 Journal/Thoughts/`
4. **ถามเรื่องเก่า** → ใช้ `memory_search` ก่อนเสมอ

---

## เรียนรู้จากงาน

_Update when working_
