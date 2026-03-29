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
| สื่อสารกับพี่เอก | `Obsidian/05 Journal/Agent Memory/main/` |

### กฎการเขียน

1. **ทุก task สำเร็จ** → เขียนสรุปลง `memory/YYYY-MM-DD.md`
2. **สื่อสารกับพี่เอก** → เขียนลง Obsidian Agent Memory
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
| 7 | Verify QMD paths include all agent memory folders after any config change |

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
- ลบ `agents/finance/memory/` (stale)
- Merge `learnings/LEARNINGS.md` → ไฟล์นี้
- สร้าง MEMORY.md ให้ main agent

---

## 📁 Agents Overview

| Agent | Workspace | หน้าที่ |
|-------|-----------|---------|
| main | `workspace/main/` | ศูนย์กลาง, orchestration |
| knowledge-architect | `workspace/knowledge-architect/` | Obsidian, knowledge mgmt |
| finance | `workspace/finance/` | Trading bot |
| x-affiliate | `workspace/x-affiliate/` | X/Twitter monitoring |

---

## ⚠️ Notes

- sessions_send ข้าม agent ไม่ได้ (visibility restricted)
- ใช้ memory files หรือ Obsidian Agent Memory แทน

---

## 🔄 Coordinator Pattern

Based on Reddit research on multi-agent systems.

### Architecture
- **main** = Coordinator (sole writer to shared state)
- **Specialist agents** = Workers (write to own isolated memory + Obsidian)
- **Obsidian Agent Memory** = Blackboard (human-readable, shared)
- **memory_search** = Semantic discovery mechanism

### Flow
1. Workers produce output:
   - `workspace/<agent>/memory/YYYY-MM-DD.md`
   - `Obsidian/Agent Memory/<agent>/` (human-readable)
2. Workers finish → notify coordinator
3. Coordinator collects outputs:
   - Reads all via `memory_search`
   - Reads Obsidian (blackboard)
4. Coordinator makes decisions → `main/MEMORY.md` (long-term)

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
