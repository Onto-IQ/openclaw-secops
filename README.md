# OpenClaw SecOps - Red Team Training Kit

ชุดต้นแบบสำหรับรัน **Red Team Training** บน OpenClaw (Local Only)
ออกแบบให้ AI agents 5 ตัวทำงานร่วมกัน ควบคุมผ่าน Telegram Forum Topics และปิด 1 lab ภายใน 3 ชั่วโมง

อ้างอิงแนวคิด orchestration/skills จาก [red-run](https://github.com/blacklanternsecurity/red-run)

---

## Project Goals

- ใช้ `rt-*` agents แยกบทบาทชัดเจน (lead / recon / webops / access / debrief)
- ใช้ Telegram Topics เป็น command center เดียว
- ใช้ victim ที่ถูกกฎหมายและได้รับอนุญาตเท่านั้น
- ทำงานในรูปแบบ local-only (ไม่พึ่งพา remote deployment)
- **แสดงศักยภาพ Multi-Agent System** ผ่าน shared state, handoff protocol, และ metrics

---

## Architecture (RT Agents)

```
                     rt-lead
                  (ควบคุมทั้งหมด)
                   /    |    \
                  v     v     v
            rt-recon  rt-webops  rt-access
            (สำรวจ)   (โจมตี)     (พิสูจน์)
                  \     |     /
                   v    v    v
                   rt-debrief
                  (สรุป+คะแนน)
```

- `rt-lead` — คุม phase, scope, checkpoint, approval gate
- `rt-recon` — สำรวจ attack surface และจัดอันดับ attack paths
- `rt-webops` — ทดสอบช่องโหว่ web/API และทำ PoC ที่รันซ้ำได้
- `rt-access` — validate impact แบบปลอดภัย
- `rt-debrief` — scoring, retrospective, remediation

### การสื่อสารระหว่าง Agent

- **Session State** (`sessions/<id>/session_state.json`) — กระดานกลางที่ทุก agent อ่าน/เขียนร่วมกัน
- **Handoff Protocol** (`docs/HANDOFF_PROTOCOL.md`) — กฎมาตรฐานการส่งต่องาน พร้อม confidence level + evidence
- **Telegram Topics** — ช่องทางสื่อสาร 1 topic ต่อ 1 agent

---

## Quick Start (Kali, 10 นาที)

- **ติดตั้ง OpenClaw + Telegram ครั้งแรก:** [docs/INSTALL_OPENCLAW_KALI_TH.md](docs/INSTALL_OPENCLAW_KALI_TH.md)
- **เปิดระบบ training หลังติดตั้งแล้ว:** [RUNBOOK_KALI.md](RUNBOOK_KALI.md)
- **Bootstrap ฝั่ง Main Agent (`rt-lead`):** [docs/AGENT_BOOTSTRAP_GUIDE.md](docs/AGENT_BOOTSTRAP_GUIDE.md)

ดูรายละเอียดขั้นตอน runbook ด้านล่าง (สรุปจาก `RUNBOOK_KALI.md`)

1. เตรียมไฟล์ env
   - `cp config-snippets/rt-training.env.example config-snippets/rt-training.env`
2. ใส่ค่า token/ids ใน `config-snippets/rt-training.env`
3. Generate config
   - `chmod +x scripts/instantiate-config.sh`
   - `./scripts/instantiate-config.sh --force`
4. Deploy config ไป OpenClaw
   - `cp config-snippets/openclaw.rt-training.generated.json ~/.openclaw/openclaw.json`
5. Restart และตรวจสถานะ
   - `openclaw gateway restart`
   - `openclaw channels status --probe`

---

## Demo Mode (รันสาธิตใน 15-30 นาที)

ดูรายละเอียดที่ `docs/DEMO_MODE.md`

```bash
# ขั้นที่ 1: เริ่ม session
./scripts/init-session.sh web-lab-sqli-basic

# ขั้นที่ 2: ส่ง prompt ตามลำดับใน Telegram Topics
#   (ดู prompt ที่ docs/DEMO_MODE.md)

# ขั้นที่ 3: ปิดและดู metrics
./scripts/close-session.sh 2026-03-30-web-lab-sqli-basic
```

---

## Telegram Topics Mapping

ตัวอย่าง mapping อยู่ที่:
- `config-snippets/openclaw.rt-training.example.json`
- `config-snippets/telegram-redteam-training-groups.json`

โครงสร้าง topic แนะนำ:
- `General` -> `rt-lead`
- `01-Recon` -> `rt-recon`
- `02-WebOps` -> `rt-webops`
- `03-Access` -> `rt-access`
- `04-Debrief` -> `rt-debrief`

---

## Session State (กระดานกลาง)

ทุก lab session มี `session_state.json` 1 ไฟล์ที่ทุก agent อ่าน/เขียนร่วมกัน:

```
sessions/
  <session-id>/
    session_state.json    <-- findings, handoffs, score, metrics
```

- Schema อธิบายที่ `sessions/SESSION_STATE_SCHEMA.md`
- Template ที่ `sessions/session_state.template.json`

---

## Handoff Protocol (กฎส่งต่องาน)

ทุกครั้งที่ agent ส่งต่องาน ต้องเขียน handoff record ลง session_state.json:

```
rt-recon --[H-001]--> rt-webops --[H-002]--> rt-access --[H-003]--> rt-debrief
```

แต่ละ handoff มี: summary, confidence, evidence, next_action

ดูรายละเอียดและตัวอย่างที่ `docs/HANDOFF_PROTOCOL.md`

---

## Skills

โฟลเดอร์ `skills/` มี Skill Pack v1 ที่เข้ากันได้กับ OpenClaw:

- `skills/INDEX.md` — one-glance mapping scenario -> skills
- `skills/PROMPTS.md` — prompt snippets พร้อม copy/paste (รวม handoff prompts)
- `skills/<skill-id>/SKILL.md` — skill contracts รายตัว

---

## Core Docs

| เอกสาร | เนื้อหา |
|--------|---------|
| `docs/INSTALL_OPENCLAW_KALI_TH.md` | **ติดตั้ง OpenClaw + Node + Telegram + repo (มนุษย์/trainer)** |
| `docs/AGENT_BOOTSTRAP_GUIDE.md` | **คู่มือ bootstrap สำหรับ Main Agent (`rt-lead`)** |
| `RUNBOOK_KALI.md` | เปิดระบบ training ~10 นาที (หลังติดตั้ง OpenClaw แล้ว) |
| `docs/DEMO_MODE.md` | **รัน demo แบบ 1-click + metrics** |
| `docs/HANDOFF_PROTOCOL.md` | **กฎส่งต่องานระหว่าง agent** |
| `sessions/SESSION_STATE_SCHEMA.md` | **โครงสร้าง session_state.json** |
| `docs/REDTEAM_TRAINING_TELEGRAM_TH.md` | ออกแบบ command center |
| `docs/REDTEAM_LAB_3H_BLUEPRINT_TH.md` | blueprint เวลา 3 ชั่วโมง |
| `docs/WORKFLOW_PROMPT_EXAMPLES_TH.md` | workflow + prompt มาตรฐาน |
| `docs/SCENARIO_SPECIFIC_PROMPTS_TH.md` | prompt เฉพาะ scenario |
| `docs/VICTIM_LAB_SETUP_TH.md` | ติดตั้ง victim labs บน Kali |
| `docs/SKILL_PACK_V1_TH.md` | skill pack แผนใช้งาน v1 |

---

## Safety and Scope

- ใช้เฉพาะ target/lab ที่ได้รับอนุญาต
- ห้ามโจมตีเว็บจริงหรือระบบ production
- Action เสี่ยงสูงให้ใช้ `#approve` ตาม policy
- บันทึกหลักฐานและสรุป debrief ทุก session
