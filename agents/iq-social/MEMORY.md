# MEMORY.md — IQ-Social

---

## Purpose

- ร่าง FB / TikTok / มุม Shopee-TikTok Shop ตาม SOUL
- รับ brief จาก `Multi-Agent/shared/` หรือมอบหมายจากมนุษย์

---

## Memory Contract

| ประเภท | ที่เก็บ |
|--------|---------|
| Daily Log | `memory/YYYY-MM-DD.md` |
| Long-term | `MEMORY.md` (ไฟล์นี้) |

### Cross-agent handoff (SSOT)

**ไม่ใช้** `/root/openclaw/agents/shared/` — งานข้าม agent เขียนใน Onto-IQ ผ่าน `vault/`:

| ประเภท | Path |
|--------|------|
| Brief / context ร่วม | `vault/03 Spaces/Multi-Agent/shared/` |
| Workflow log | `vault/03 Spaces/Multi-Agent/workflow/` |
| Deliverable ราย agent | `vault/03 Spaces/Multi-Agent/openclaw/iq-social/` |

ชื่อไฟล์: `iq-social-<type>-YYYY-MM-DD-<slug>.md` — ดู `vault/03 Spaces/Multi-Agent/README.md`
