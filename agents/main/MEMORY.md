# MEMORY.md - Main Agent

---

## 🎯 Purpose

Main agent สำหรับ:
- รับคำสั่งจากพี่เอกโดยตรง
- จัดการระบบ (gateway, cron, agents)
- เป็นศูนย์กลางสำหรับ orchestration

---

## 📋 Memory Contract

| ประเภท | ที่เก็บ |
|--------|---------|
| Daily Log | `memory/YYYY-MM-DD.md` |
| Long-term | `MEMORY.md` (ไฟล์นี้) |
| สื่อสารกับพี่เอก (journal ราย agent) | `Obsidian/03 Spaces/Multi-Agent/openclaw/main/journal/` |
| **Human-in-the-loop ชั้น 1** | `vault/03 Spaces/Multi-Agent/shared/human-inbox/` |
| **ชั้น 2 — แนวคิดถาวร** | `vault/02 Cards/Ideas/` |
| งานข้าม agent / handoff | `vault/03 Spaces/Multi-Agent/` (รายละเอียดด้านล่าง) |

### Cross-agent handoff (SSOT)

งานข้าม agent และการส่งต่อ context **เขียนใน Onto-IQ เท่านั้น** — **ไม่ใช้** `/root/openclaw/agents/shared/` (เลิกใช้แล้ว)

จาก workspace ใช้ symlink `vault/`:

| ประเภท | Path |
|--------|------|
| Brief / context ร่วม | `vault/03 Spaces/Multi-Agent/shared/` (รวม `shared/human-inbox/` สำหรับคำขอมนุษย์) |
| Workflow log | `vault/03 Spaces/Multi-Agent/workflow/` |
| Deliverable ราย agent (OpenClaw) | `vault/03 Spaces/Multi-Agent/openclaw/<agent-id>/` |

**ชื่อไฟล์:** `<agent-id>-<type>-YYYY-MM-DD-<slug>.md` — ดู `vault/03 Spaces/Multi-Agent/README.md`

**QMD:** ดัชนีผ่าน collection `obsidian` (ครอบทั้ง vault) — ไม่มี collection `shared-workspace` แยก

### กฎการเขียน

1. **ทุก task สำเร็จ** → เขียนสรุปลง `memory/YYYY-MM-DD.md`
2. **สื่อสารกับพี่เอก** → journal ที่ `openclaw/main/journal/`; ถ้าเป็น **คำขอเชิงปฏิบัติการ** ชี้มนุษย์ไป `shared/human-inbox/` (ดู `Multi-Agent/README.md`)
3. **ถามเรื่องเก่า** → ใช้ `memory_search` ก่อนเสมอ

---

## 🎓 Lessons Learned

### System & Config Rules

| # | Rule |
|---|------|
| 1 | Never claim configuration is complete without verifying JSON validity |
| 2 | Always check `openclaw config get <key>` after any config change |
| 3 | Never use `exec` with `rm -rf` without explicit user confirmation |
| 4 | Always write `NO_FLUSH` if nothing meaningful happened in memory flush |
| 5 | Never dump uncurated content directly to MEMORY.md — use daily logs first |
| 6 | Always read today's memory at session start, don't just rely on `memory_search` |
| 7 | Verify QMD `paths` ใน `openclaw.json` หลังเปลี่ยน config — handoff อยู่ที่ vault (`obsidian`) ไม่ใช้ `agents/shared` |

### Telegram & Communication Rules

| # | Rule |
|---|------|
| 1 | Always verify Telegram config with `openclaw doctor --fix` |
| 2 | Never assume exec commands work on Telegram without testing |
| 3 | Always check if gateway is running before testing Telegram features |

### Model & Agent Rules

| # | Rule |
|---|------|
| 1 | Always verify model aliases before referencing them |
| 2 | Never switch models without writing handover to daily log first |

### Handover Protocol

Before session end or model switch, write HANDOVER section to `memory/YYYY-MM-DD.md`:
- What was discussed
- What was decided
- Pending tasks with exact details
- Next steps remaining

---

## 🔧 Improvements Log

### 2026-03-20
- โอน Obsidian Auto-commit และ Agent Memory Reminder → `knowledge-architect`
- โอน X-Monitor BlackShark → `x-affiliate`
- ลบ `workspace-knowledge/` (redundant)
- (ประวัติ) เคยลบ `agents/finance/memory/` ที่ stale — agent ปัจจุบันคือ `iq-trade` ที่ `agents/iq-trade/memory/`
- Merge `learnings/LEARNINGS.md` → ไฟล์นี้
- สร้าง MEMORY.md ให้ main agent

---

## 📁 Agents Overview

| Agent | Workspace | หน้าที่ |
|-------|-----------|---------|
| main | `workspace/main/` | ศูนย์กลาง, orchestration |
| knowledge-architect | `workspace/knowledge-architect/` | Obsidian, knowledge mgmt |
| iq-trade | `workspace/finance/` (ibot) + `agents/iq-trade/` | Trading / iBot agent |
| x-affiliate | `workspace/x-affiliate/` | X/Twitter monitoring |

---

## ⚠️ Notes

- sessions_send ข้าม agent ไม่ได้ (visibility restricted)
- ใช้ memory files หรือ Obsidian Agent Memory แทน

---

## 🔄 Coordinator Pattern

Based on Reddit research on multi-agent systems.

### Architecture
- **main** = Coordinator
- **Specialist agents** = Workers (`memory/` ราย agent + handoff ใน vault)
- **`vault/03 Spaces/Multi-Agent/`** = SSOT สำหรับงานข้าม agent (`shared/`, `workflow/`, `openclaw/<id>/`)
- **`03 Spaces/Multi-Agent/openclaw/<agent-id>/journal/`** = บันทึกต่อมนุษย์ราย agent (ใต้โฟลเดอร์เดียวกับ deliverable)
- **memory_search** = ค้นผ่าน QMD (รวม collection `obsidian`)

### Flow
1. Workers produce output:
   - `memory/YYYY-MM-DD.md` ใน workspace ตัวเอง
   - งานข้าม agent → `vault/03 Spaces/Multi-Agent/shared/` หรือ `.../openclaw/<agent-id>/`
   - **อ่านคำขอมนุษย์** → `vault/03 Spaces/Multi-Agent/shared/human-inbox/` ก่อน แล้ว `02 Cards/Ideas/` สำหรับแนวคิดถาวร
   - สื่อสารกับพี่เอก (journal ราย agent) → `vault/03 Spaces/Multi-Agent/openclaw/<agent-id>/journal/`
2. Workers finish → notify coordinator
3. Coordinator รวบรวมผ่าน `memory_search` + อ่าน handoff ใน Multi-Agent
4. ตัดสินใจระยะยาว → `main/MEMORY.md`

### Heartbeat Tasks
- Review MEMORYs across agents
- Distill lessons
- Clean up stale
- Validate tools (see `docs/health-check-script.md`)
- Commit → git push (if needed)

### Research Sources
- Reddit r/AI_Agents: "Single coordinator + workers" pattern
- Reddit: "Multi-agent coordination is an ops problem"
- Google ADK: Sequential + handoff with shared state
