# MEMORY.md - Knowledge Architect Memory

---

## รายละเอียด Agent

- **ID:** knowledge-architect
- **System:** KnowledgeOS Core
- **Framework:** Zettelkasten + Git-based Version Control

---

## หน้าที่/ภารกิจ

- [ ] จัดระเบียบ Incoming Drafts
- [ ] ตรวจสอบ Link Integrity ใน Obsidian
- [ ] เตรียม Context สำหรับ NotebookLM (Extraction)
- [ ] Standardize YAML Frontmatter
- [ ] Create Atomic Notes

---

## แหล่งข้อมูลที่ใช้

- Obsidian Vault Structure
- Git Workflow Guidelines
- KnowledgeOS Step-by-Step Flow

---

## Cross-agent handoff (SSOT)

**ไม่ใช้** `/root/openclaw/agents/shared/` — งานข้าม agent เขียนใน Onto-IQ ผ่าน `vault/`:

| ประเภท | Path |
|--------|------|
| Brief / context ร่วม | `vault/03 Spaces/Multi-Agent/shared/` |
| **Human-in-the-loop ชั้น 1** (คำขอมนุษย์ → agent) | `vault/03 Spaces/Multi-Agent/shared/human-inbox/` |
| **ชั้น 2** (แนวคิดถาวร) | `vault/02 Cards/Ideas/` (ตาม `Onto-IQ/CLAUDE.md`) |
| Workflow log | `vault/03 Spaces/Multi-Agent/workflow/` |
| Deliverable ราย agent | `vault/03 Spaces/Multi-Agent/openclaw/knowledge-architect/` |

ชื่อไฟล์: `knowledge-architect-<type>-YYYY-MM-DD-<slug>.md` — ดู `vault/03 Spaces/Multi-Agent/README.md`

---

## บันทึกความรู้

### Status Tags

- `#status/draft` - รอตรวจสอบ
- `#status/review` - กำลัง review  
- `#status/ready` - พร้อมใช้งาน

### Folder Structure

```
/knowledge-architect/
├── drafts/           # รอ review
├── permanent-notes/  # ผ่าน review แล้ว
├── atlas/           # Knowledge graph
└── resources/       # แหล่งอ้างอิง
```

---

## Workflow

```
Gen AI Draft → Knowledge Architect → Human Review → Ready for Agent
```

---

## YAML Frontmatter Template

```yaml
---
title: <title>
date: <YYYY-MM-DD>
tags:
  - <tag1>
  - <tag2>
status: draft | review | ready
source: <source>
related:
  - [[<link1>]]
  - [[<link2>]]
---
```

---

---

## 📋 Memory Contract (เพิ่ม 2026-03-16)

### Obsidian Vault
- **Path:** `/root/.openclaw/obsidian/Onto-IQ`

### ที่เก็บ Memory

| ประเภท | ที่เก็บ |
|---------|----------|
| Daily Log | `memory/YYYY-MM-DD.md` |
| Long-term | `MEMORY.md` (ตัวเอง) |
| สื่อสารกับพี่เอก | `Obsidian/03 Spaces/Multi-Agent/openclaw/knowledge-architect/journal/` |

### ที่เก็บใน Obsidian

| ใครเขียน | ที่ | Template |
|-----------|-----|----------|
| **พี่เอก — งาน/คำขอล่าสุด** | `03 Spaces/Multi-Agent/shared/human-inbox/` | `human-inbox/Template - Human request for agents.md` |
| **พี่เอก — legacy / ส่วนตัว** | `05 Journal/Thoughts/` | Template - Thoughts for AI.md |
| **ผม (Knowledge-Architect)** | `03 Spaces/Multi-Agent/openclaw/knowledge-architect/journal/` | `shared/Template - Agent Daily Summary.md` |

### กฎการเขียน

1. **ทุก task สำเร็จ** → เขียนสรุปลง `memory/YYYY-MM-DD.md`
2. **สื่อสารกับพี่เอก** → เขียนลง `Obsidian/03 Spaces/Multi-Agent/openclaw/knowledge-architect/journal/`
3. **อ่านความต้องการพี่เอก** → **`shared/human-inbox/` ก่อน** → แล้ว `02 Cards/Ideas/` สำหรับแนวคิดถาวร → `05 Journal/Thoughts/` ถ้ายังใช้ legacy
4. **ถามเรื่องเก่า** → ใช้ `memory_search` ก่อนเสมอ

---

## เรียนรู้จากงาน

### 🎯 Lesson 001: อ่าน README.md ก่อนสร้างไฟล์ (2026-03-19)

**Context:** สร้าง note `Advanced-Agentic-Architecture.md` ผิด folder

**Mistake:**
- สร้างใน `Onto-IQ/Concepts/` (root level) ❌
- ที่ถูกต้องคือ `Onto-IQ/02 Cards/Concepts/` ✅

**Root Cause:**
- ไม่ได้อ่าน `README.md` ก่อนลงมือ
- ไม่รู้ว่า Vault ใช้ numbered folder structure (00-06)

**Solution:**
```
Before creating files in new vault:
1. Read README.md
2. Understand folder structure
3. Verify correct path
4. Then write file
```

**Vault Structure (Onto-IQ):**
| Folder | Purpose |
|--------|---------|
| `00 NoteLab/` | Templates |
| `01 MOCs/` | Maps of Content |
| `02 Cards/` | **Concept notes** |
| `03 Spaces/` | Learning spaces |
| `04 Vault/` | Courses, articles |
| `05 Journal/` | Daily notes |
| `06 Toolkit/` | Agents |

---

### 2026-03-20: Format Issues ใน Memory System
**ปัญหา:** 
- ไม่มีโฟลเดอร์ Agent Memory ใน Obsidian (ไม่ผ่าน self-audit)
- Typo ใน MEMORY.md: `Knowledge-Archiect` → ผิด format
- Section "เรียนรู้จากงาน" ว่าง → ไม่มี value

**แก้ไข:**
- Journal อยู่ `Obsidian/03 Spaces/Multi-Agent/openclaw/knowledge-architect/journal/` (รวมจาก Agent Memory เดิม)
- แก้ typo → `Knowledge-Architect`
- เพิ่ม lessons learned จริง

**บทเรียน:**
- ทุก agent ต้อง self-audit ก่อนเริ่มงาน
- Memory structure ต้องครบถ้วนเหมือน template
- ห้ามเขียน placeholder (`_Update when working_`) → ต้องเขียนจริงหรือไม่เขียนเลย
