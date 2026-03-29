# MEMORY.md — IQ-Trade

---

## Purpose

- งาน trading / iBot ตาม workspace นี้ (runtime ยังใช้ `~/.openclaw/workspace/finance/` สำหรับ ibot)
- งานข้าม agent ที่เกี่ยว Onto-IQ ใช้ vault ด้านล่าง

---

## Memory Contract

| ประเภท | ที่เก็บ |
|--------|---------|
| Daily Log | `memory/YYYY-MM-DD.md` (สร้างเมื่อมีงาน) |
| Long-term | `MEMORY.md` (ไฟล์นี้) |

### Cross-agent handoff (SSOT)

**ไม่ใช้** `/root/openclaw/agents/shared/` — งานข้าม agent เขียนใน Onto-IQ ผ่าน `vault/`:

| ประเภท | Path |
|--------|------|
| Brief / context ร่วม | `vault/03 Spaces/Multi-Agent/shared/` |
| Workflow log | `vault/03 Spaces/Multi-Agent/workflow/` |
| Deliverable ราย agent | `vault/03 Spaces/Multi-Agent/openclaw/iq-trade/` |

ชื่อไฟล์: `iq-trade-<type>-YYYY-MM-DD-<slug>.md` — ดู `vault/03 Spaces/Multi-Agent/README.md`
