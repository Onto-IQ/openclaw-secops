# MEMORY.md - Market Pulse Agent

---

## 🎯 Purpose

Agent สำหรับ:
- ติดตาม market sentiment
- วิเคราะห์ pulse ของตลาด
- แจ้งเตือนความผิดปกติ

---

## 📋 Memory Contract

| ประเภท | ที่เก็บ |
|--------|---------|
| Daily Log | `memory/YYYY-MM-DD.md` |
| Long-term | `MEMORY.md` (ไฟล์นี้) |
| งานข้าม agent / handoff | `vault/03 Spaces/Multi-Agent/` (ดูด้านล่าง) |

### Cross-agent handoff (SSOT)

**ไม่ใช้** `/root/openclaw/agents/shared/` — งานข้าม agent เขียนใน Onto-IQ ผ่าน `vault/`:

| ประเภท | Path |
|--------|------|
| Brief / context ร่วม | `vault/03 Spaces/Multi-Agent/shared/` |
| Workflow log | `vault/03 Spaces/Multi-Agent/workflow/` |
| Deliverable ราย agent | `vault/03 Spaces/Multi-Agent/openclaw/iq-analyst/` |

ชื่อไฟล์: `iq-analyst-<type>-YYYY-MM-DD-<slug>.md` — ดู `vault/03 Spaces/Multi-Agent/README.md`

---

## 🔧 Improvements Log

### 2026-03-20
- สร้าง MEMORY.md (เดิมไม่มี)

---

## 🎓 Lessons Learned

(ยังไม่มี — จะเพิ่มเมื่อมีบทเรียน)
