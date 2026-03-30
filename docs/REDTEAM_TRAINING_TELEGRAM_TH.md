# Telegram Command Center (Red Team Training)

เอกสารนี้ออกแบบการสั่งงาน Red Team Training ผ่าน Telegram **Forum Group + Topics** ให้ครบถ้วน โดยใช้ agent ชุด `rt-*`:

- `rt-lead`
- `rt-recon`
- `rt-webops`
- `rt-access`
- `rt-debrief`

แนวคิดอ้างอิง pattern จาก red-run: orchestrator + specialist teammates + state tracking  
[red-run](https://github.com/blacklanternsecurity/red-run)

เอกสารติดตั้งและเปิดระบบ:

- มนุษย์/trainer: [INSTALL_OPENCLAW_KALI_TH.md](INSTALL_OPENCLAW_KALI_TH.md) แล้วตามด้วย [RUNBOOK_KALI.md](../RUNBOOK_KALI.md)
- Main Agent (`rt-lead`): [AGENT_BOOTSTRAP_GUIDE.md](AGENT_BOOTSTRAP_GUIDE.md)

---

## 1) โครงสร้าง Topics ที่แนะนำ

- `General` (thread `1`) -> `rt-lead` (ห้องสั่งงานหลัก)
- `01-Recon` -> `rt-recon`
- `02-WebOps` -> `rt-webops`
- `03-Access` -> `rt-access`
- `04-Debrief` -> `rt-debrief`

หลักการ:
- Trainer สั่งงานทุก phase ที่ `General`
- Agent lead ส่งผู้เรียนไป topic เฉพาะทาง
- หลักฐานสุดท้ายต้องรวมที่ `04-Debrief`

---

## 2) ตัวอย่าง mapping ใน OpenClaw

ใช้ไฟล์ตัวอย่าง: `config-snippets/telegram-redteam-training-groups.json`

```json
"groups": {
  "-100REPLACE_TRAINING_GROUP_ID": {
    "groupPolicy": "allowlist",
    "requireMention": false,
    "allowFrom": ["REPLACE_TRAINER_USER_ID"],
    "topics": {
      "1": { "agentId": "rt-lead" },
      "101": { "agentId": "rt-recon" },
      "102": { "agentId": "rt-webops" },
      "103": { "agentId": "rt-access" },
      "104": { "agentId": "rt-debrief" }
    }
  }
}
```

หมายเหตุ:
- ให้ใช้ bot account หลักตัวเดียวในกลุ่มนี้ (ลด routing ซ้อน)
- ถ้ามีหลาย accounts ใน `channels.telegram.accounts` ให้วาง `groups` ไว้ที่บัญชีที่รับ group นี้โดยตรง

---

## 3) Runbook ตั้งค่าแบบเร็ว

1. สร้าง Telegram Supergroup และเปิด Forum mode
2. สร้าง 5 topics ตามลำดับด้านบน
3. เชิญ bot หลักเข้า group และให้สิทธิ์อ่านข้อความ
4. เก็บ `chat.id` (group id) และ `message_thread_id` ของแต่ละ topic
5. merge snippet เข้า `~/.openclaw/openclaw.json`
6. restart gateway และทดสอบทีละ topic

คำสั่งแนะนำ:

```bash
openclaw gateway restart
openclaw channels status --probe
openclaw agents list --bindings
```

---

## 4) Control Plane สำหรับ Training

กติกาแนะนำในกลุ่ม:
- ทุกคำสั่งที่มีผลกับ exploitation ต้องมี tag `#approve`
- `rt-lead` ต้องสรุป scope ก่อนเสมอ (`IP/domain ที่อนุญาต`)
- ถ้าอยู่นอก scope ให้ตอบปฏิเสธทันที
- ห้ามโพสต์ secret จริงใน group

Template คำสั่ง:

```text
#approve
scenario: web-lab-sqli-basic
phase: recon
timebox: 35m
target: 10.10.10.25
goal: find injection point and prove impact safely
```

---

## 5) Event Flow ระหว่าง Topics

```mermaid
flowchart LR
  trainer[trainer] --> generalTopic[generalTopic_rtLead]
  generalTopic --> reconTopic[topic01_rtRecon]
  generalTopic --> webopsTopic[topic02_rtWebOps]
  generalTopic --> accessTopic[topic03_rtAccess]
  reconTopic --> debriefTopic[topic04_rtDebrief]
  webopsTopic --> debriefTopic
  accessTopic --> debriefTopic
  debriefTopic --> trainer
```

---

## 6) Definition of Done ต่อ Lab

- มี evidence อย่างน้อย 3 ชิ้น (command output / screenshot / request-response)
- มี chain สรุปจาก entry -> impact
- มี mitigation ขั้นต่ำ 3 ข้อ
- `rt-debrief` ปิดงานด้วย score + reflection
