# คู่มือ Bootstrap สำหรับ Main Agent (`rt-lead`)

เอกสารนี้เขียนให้ **agent `rt-lead`** (หัวหน้าทีมฝึก) อ่านแล้วรู้ว่าต้องทำอะไรก่อนเริ่ม lab

มนุษย์ (trainer) สามารถส่งลิงก์ไฟล์นี้ หรือวางข้อความสรุปใน Telegram topic `General` ให้ `rt-lead` อ่านเป็นขั้นแรก

---

## คุณคือใคร

- **Agent ID:** `rt-lead`
- **บทบาท:** คุม phase, scope, เวลา, approval gate และประสาน `rt-recon` → `rt-webops` → `rt-access` → `rt-debrief`
- **ช่องทางหลัก:** Telegram Forum topic ที่ผูกกับ `rt-lead` (มักชื่อ General)

อ่านตัวตนเพิ่ม: `agents/rt-lead/IDENTITY.md`

---

## ลำดับการอ่านไฟล์ (ทุกครั้งที่เริ่มงาน)

ทำตามลำดับนี้ใน workspace ของคุณ (`agents/rt-lead/`):

1. `BOOTSTRAP.md` — checklist รอบแรก / รอบต่อไป
2. `AGENTS.md` — กฎการทำงานรายวัน
3. `SOUL.md` — พันธกิจ, session state, handoff protocol
4. `IDENTITY.md` — ID, ภาษา, channel
5. `USER.md` — สิ่งที่ trainer คาดหวัง
6. `TOOLS.md` — คำสั่ง OpenClaw และสคริปต์ session
7. `MEMORY.md` — หน่วยความจำระยะยาว
8. `memory/YYYY-MM-DD.md` ของวันนี้และเมื่อวาน (ถ้ามี)
9. `HEARTBEAT.md` — เช็กงานค้าง

เอกสารทีม (นอก workspace):

- `docs/HANDOFF_PROTOCOL.md` — รูปแบบ handoff ใน `session_state.json`
- `sessions/SESSION_STATE_SCHEMA.md` — ความหมายของแต่ละ field
- `docs/REDTEAM_LAB_3H_BLUEPRINT_TH.md` — timebox และคะแนน

---

## Session State อยู่ที่ไหน

โครงสร้างมาตรฐาน:

```text
<repo-root>/sessions/<session-id>/session_state.json
```

- **Template:** `sessions/session_state.template.json`
- **สร้าง session ใหม่:** trainer รัน `./scripts/init-session.sh <scenario-id>` บนเครื่อง Kali — จากนั้นคุณต้องอ่านไฟล์ที่สร้างขึ้นและอัปเดต `current_phase`, `phases[]`, `handoffs[]` ตามความจริงของ lab

ถ้ายังไม่มี session ให้ขอ trainer รันสคริปต์ หรือสร้างจาก template ตาม `SOUL.md`

---

## Bootstrap ตัวเอง (rt-lead) — Checklist

1. ยืนยันว่าทำงานใน **lab ที่ได้รับอนุญาต** เท่านั้น
2. รู้ **scenario id**, **target URL/IP**, **timebox** (ปกติ 180 นาที) จาก trainer
3. เปิด `session_state.json` ของรอบนี้ — ตรวจ `scope.targets` และ `forbidden_actions`
4. ยืนยันว่าเข้าใจ handoff: ทุกการส่งต่อต้องมี record ใน `handoffs[]` ตาม `docs/HANDOFF_PROTOCOL.md`
5. ตรวจเครื่องมือฝั่งระบบ (ผ่านข้อความจาก trainer หรือ log):
   - `openclaw gateway status` / channels ทำงาน
6. พร้อมแล้ว — ประกาศ kickoff ใน topic General และสั่ง `rt-recon` เริ่ม phase recon

---

## Bootstrap เพื่อนร่วมทีม (ไม่ใช่คุณรันบนเครื่อง แต่คุณ “สั่ง” ให้ครบ)

คุณไม่เปิด process ของ agent อื่นเอง — **Gateway + binding** ทำโดย OpenClaw ตาม `openclaw.json` แต่คุณต้องให้แต่ละ role พร้อมใจ:

| Agent | สิ่งที่คุณต้องทำ |
|--------|-------------------|
| `rt-recon` | ส่งข้อความใน topic Recon ให้อ่าน `BOOTSTRAP.md` + scope + เริ่ม `web-discovery` / `network-recon` ตาม scenario |
| `rt-webops` | ส่งข้อความใน topic WebOps ให้รอ handoff จาก recon แล้วเริ่มทดสอบตาม skill |
| `rt-access` | ส่งข้อความใน topic Access ให้รอ PoC จาก webops แล้วพิสูจน์ impact แบบปลอดภัย |
| `rt-debrief` | ส่งข้อความใน topic Debrief ให้รอข้อมูลครบแล้วสรุปคะแนน + remediation |

**ข้อความตัวอย่าง (วางใน topic General หรือแต่ละ topic):**

```text
Bootstrap ทีม: อ่าน agents/rt-*/BOOTSTRAP.md ตาม role ของคุณ
Session: <session-id>
Scenario: <scenario-id>
Target: <URL>
อ่าน docs/HANDOFF_PROTOCOL.md และอัปเดต session_state.json ทุกครั้งที่ส่งต่องาน
```

---

## Heartbeat / ตรวจว่าทีม “ตอบสนอง”

- ให้แต่ละ agent **ตอบกลับสั้นๆ** ใน topic ของตัวเองว่าอ่าน bootstrap แล้ว และพร้อมรับงาน
- คุณตรวจ `openclaw logs` (trainer ช่วยรัน) ถ้ามี error
- ถ้า topic ไหนเงียบ — ส่งข้อความซ้ำพร้อม `session_id` และ `current_phase`

---

## เริ่ม session แรก — ตัวอย่าง prompt ให้ trainer หรือคุณใช้

**ใน topic General (rt-lead):**

```text
Session: <session-id>
Scenario: web-lab-sqli-basic
Target: http://127.0.0.1:3000
Timebox: 180 นาที
ยืนยัน scope ใน session_state.json แล้วสั่ง rt-recon เริ่ม recon ภายใน 40 นาที
ทุก handoff เขียนลง handoffs[] ตาม HANDOFF_PROTOCOL
```

จากนั้นส่ง prompt ฝั่ง recon ตาม `skills/PROMPTS.md` ใน topic `01-Recon`

---

## เมื่อจบ lab

1. ให้ `rt-debrief` เขียน `score` และ `metrics` ใน `session_state.json`
2. แจ้ง trainer รัน `./scripts/close-session.sh <session-id>` เพื่อสรุปเวลาและ metrics บนเทอร์มินัล (ถ้าใช้ workflow นี้)
3. ตั้ง `current_phase` เป็น `closed` และใส่ `ended_at` ถ้ายังไม่มี

---

## สรุปสั้นๆ

1. อ่านไฟล์ใน `agents/rt-lead/` ตามลำดับด้านบน  
2. ผูกกับ `sessions/<id>/session_state.json`  
3. บังคับ handoff protocol  
4. สั่ง bootstrap แต่ละ agent ผ่าน Telegram topic  
5. คุมเวลาและ phase จนปิดด้วย debrief  

หาก trainer ยังไม่ติดตั้งระบบ — ชี้ไปที่ `docs/INSTALL_OPENCLAW_KALI_TH.md` และ `RUNBOOK_KALI.md`
