# MEMORY.md — IQ-Trade

---

## Purpose

- งาน trading / iBot ตาม workspace นี้ (runtime ยังใช้ `~/.openclaw/workspace/finance/` สำหรับ ibot)
- **Vault:** ใช้ **`03 Spaces/Multi-Agent/`** (openclaw/iq-trade, journal, shared, workflow) เป็น SSOT ข้าม agent — **ไม่ใช่** “ไม่แตะ vault”; แต่ **ไม่** เป็น owner ของ `02 Cards/` / librarian (มอบ KA)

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
| Brief / context ร่วม | `vault/03 Spaces/Multi-Agent/shared/` (รวม `shared/human-inbox/` เมื่อเกี่ยวข้อง) |
| Workflow log | `vault/03 Spaces/Multi-Agent/workflow/` |
| Deliverable ราย agent | `vault/03 Spaces/Multi-Agent/openclaw/iq-trade/` |

ชื่อไฟล์: `iq-trade-<type>-YYYY-MM-DD-<slug>.md` — ดู `vault/03 Spaces/Multi-Agent/README.md`
