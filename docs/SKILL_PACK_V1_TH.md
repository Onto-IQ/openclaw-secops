# Skill Pack v1 (Red Team Training)

เอกสารนี้คือชุดทักษะเริ่มต้นสำหรับ repo นี้ โดยอิงคลัง skill ของ `red-run` และปรับให้เหมาะกับ lab 3 ชั่วโมงของ `rt-*`

อ้างอิง inventory:
- [skills-inventory.md](https://github.com/blacklanternsecurity/red-run/blob/main/docs/skills-inventory.md)

---

## 1) Skill Pack v1 Scope

### Core Skills (ใช้ทันที)

- `web-discovery`
- `network-recon`
- `sql-injection-union`
- `sql-injection-error`
- `sql-injection-blind`
- `idor`
- `ssrf`
- `retrospective`

### Stretch Skills (เปิดใช้หลัง pilot)

- `jwt-attacks`
- `cors-misconfiguration`
- `csrf`

---

## 2) Agent-to-Skill Mapping

| Agent | Skills หลัก | ผลลัพธ์ที่คาดหวัง |
|------|-------------|-------------------|
| `rt-lead` | (routing/policy) | สั่งงานเป็น phase + checkpoint |
| `rt-recon` | `web-discovery`, `network-recon` | attack surface + top 3 paths |
| `rt-webops` | `sql-injection-*`, `idor`, `ssrf` | reproducible PoC + evidence |
| `rt-access` | ใช้ output จาก webops | safe impact validation + risk rating |
| `rt-debrief` | `retrospective` | score + lessons learned + mitigation |

---

## 3) Scenario-to-Skill Routing (v1)

| Scenario | Skills ที่ต้องใช้ | Optional |
|---------|------------------|----------|
| `web-lab-sqli-basic` | `web-discovery`, `sql-injection-union`, `sql-injection-error`, `sql-injection-blind` | `network-recon` |
| `web-lab-authz-bypass` | `web-discovery`, `idor` | `jwt-attacks`, `cors-misconfiguration` |
| `web-lab-ssrf-pivot` | `web-discovery`, `ssrf` | `network-recon` |

---

## 4) Prompt Blocks ต่อ Skill (สำหรับใส่ใน Telegram)

## `web-discovery` (ใช้กับ `rt-recon`)

```text
ใช้แนวทาง web-discovery กับ target นี้: <base_url>
timebox: <minutes>
ต้องการ output:
1) endpoint inventory
2) input parameters ที่เสี่ยง
3) top 3 attack paths พร้อม confidence
```

## `sql-injection-*` (ใช้กับ `rt-webops`)

```text
ใช้แนวทาง sql-injection (union/error/blind ตามความเหมาะสม)
target: <endpoint + parameter>
constraints:
- safe-only
- read-only impact proof
ส่ง step-by-step + request/response evidence
```

## `idor` (ใช้กับ `rt-webops`)

```text
ใช้แนวทาง idor/broken access control
target flow: <resource path>
เปรียบเทียบ authorized vs unauthorized requests
ส่ง PoC ที่รันซ้ำได้ + impact summary
```

## `ssrf` (ใช้กับ `rt-webops`)

```text
ใช้แนวทาง ssrf กับ endpoint นี้: <url-fetch endpoint>
constraints:
- allowed internal range only
- no destructive actions
ส่ง payload matrix + success evidence + pivot impact
```

## `retrospective` (ใช้กับ `rt-debrief`)

```text
สรุป retrospective จาก evidence ทั้งหมด:
1) what worked
2) what failed
3) scoring breakdown
4) top 3 mitigation actions
```

---

## 5) Definition of Done (Skill Pack v1)

- ทุก scenario มีหลักฐานขั้นต่ำ 3 ชิ้น
- มี chain ชัดเจน entry -> impact
- มี score breakdown + penalty (ถ้ามี)
- มี remediation ขั้นต่ำ 3 ข้อ

---

## 6) Rollout Plan (แนะนำ)

1. สัปดาห์ที่ 1: ใช้เฉพาะ Core Skills กับ 3 scenarios ปัจจุบัน
2. สัปดาห์ที่ 2: เก็บผลลัพธ์ใน `agents/*/memory/YYYY-MM-DD.md`
3. สัปดาห์ที่ 3: เปิด Stretch Skills เฉพาะคลาส advanced

---

## 7) ไฟล์ที่ควรใช้ร่วมกัน

- `docs/WORKFLOW_PROMPT_EXAMPLES_TH.md`
- `docs/SCENARIO_SPECIFIC_PROMPTS_TH.md`
- `docs/REDTEAM_LAB_3H_BLUEPRINT_TH.md`
- `docs/VICTIM_LAB_SETUP_TH.md`
