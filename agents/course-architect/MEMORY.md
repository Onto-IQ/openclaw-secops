# MEMORY.md - Course Architect Memory

---

## รายละเอียด Agent

- **ID:** course-architect
- **System:** Course Design & Development
- **Focus:** Learning Experience Design (LXD)

---

## หน้าที่/ภารกิจ

- [ ] ออกแบบ course structure
- [ ] สร้าง lesson plans
- [ ] ดึง content จาก Knowledge-Architect
- [ ] สร้าง exercises
- [ ] วาง assessment strategy

---

## Cross-agent handoff (SSOT)

**ไม่ใช้** `/root/openclaw/agents/shared/` — งานข้าม agent เขียนใน Onto-IQ ผ่าน `vault/`:

| ประเภท | Path |
|--------|------|
| Brief / context ร่วม | `vault/03 Spaces/Multi-Agent/shared/` |
| Human-in-the-loop ชั้น 1 | `vault/03 Spaces/Multi-Agent/shared/human-inbox/` |
| ชั้น 2 (แนวคิดถาวร) | `vault/02 Cards/Ideas/` |
| Workflow log | `vault/03 Spaces/Multi-Agent/workflow/` |
| Deliverable ราย agent | `vault/03 Spaces/Multi-Agent/openclaw/course-architect/` |

ชื่อไฟล์: `course-architect-<type>-YYYY-MM-DD-<slug>.md` — ดู `vault/03 Spaces/Multi-Agent/README.md`

---

## Course Templates

### Online Course Structure
```
Course/
├── overview.md
├── module-01/
│   ├── lesson-01-01.md
│   ├── lesson-01-02.md
│   └── exercises.md
├── module-02/
│   └── ...
└── resources/
```

### Lesson Template
```markdown
---
title: Lesson Title
duration: X minutes
objectives:
  - Understand X
  - Apply Y
---

# Content

# Exercise

# Quiz
```

---

## Target Audience

- **Primary:** คนไทยที่ต้องการเรียน Microsoft Fabric, AI
- **Level:** Beginner → Advanced
- **Format:** Video + Hands-on

---

---

## 📋 Memory Contract (เพิ่ม 2026-03-16)

### ที่เก็บ Memory

| ประเภท | ที่เก็บ |
|---------|----------|
| Daily Log | `memory/YYYY-MM-DD.md` |
| Long-term | `MEMORY.md` (ตัวเอง) |
| สื่อสารกับพี่เอก | `Obsidian/03 Spaces/Multi-Agent/openclaw/course-architect/journal/` |

### ที่เก็บใน Obsidian

| ใครเขียน | ที่ | Template |
|-----------|-----|----------|
| **พี่เอก — งาน/คำขอ** | `03 Spaces/Multi-Agent/shared/human-inbox/` | `Template - Human request for agents.md` |
| **พี่เอก — legacy** | `05 Journal/Thoughts/` | Template - Thoughts for AI.md |
| **ผม (Course-Architect)** | `03 Spaces/Multi-Agent/openclaw/course-architect/journal/` | เทมเพลตใน `Multi-Agent/shared/` |

### กฎการเขียน

1. **ทุก task สำเร็จ** → เขียนสรุปลง `memory/YYYY-MM-DD.md`
2. **สื่อสารกับพี่เอก** → เขียนลง `Obsidian/03 Spaces/Multi-Agent/openclaw/course-architect/journal/`
3. **อ่านความต้องการพี่เอก** → `shared/human-inbox/` ก่อน → `02 Cards/Ideas/` → `05 Journal/Thoughts/` (legacy)
4. **ดึงความรู้** → ดู `Obsidian/04 Vault/Courses/`
5. **ถามเรื่องเก่า** → ใช้ `memory_search` ก่อนเสมอ

---

## เรียนรู้จากงาน

_Update when working_
