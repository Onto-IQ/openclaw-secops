# Workflow และ Prompt Examples (RT Agents)

เอกสารนี้เป็นตัวอย่างพร้อมใช้สำหรับคุยกับ `rt-*` ผ่าน Telegram Topics

ดู prompt เฉพาะราย scenario เพิ่มเติมที่:
- `docs/SCENARIO_SPECIFIC_PROMPTS_TH.md`
- `docs/SKILL_PACK_V1_TH.md`

## Victim / เป้าหมาย (ใช้เฉพาะ lab ที่ได้รับอนุญาต)

ในเอกสารนี้คำว่า **victim** หมายถึง **แอปฝึกที่ถูกกฎหมายและได้รับอนุญาตเท่านั้น** ไม่ใช้เว็บจริงบนอินเทอร์เน็ตเป็นเป้าฝึก

ตัวอย่างที่นิยมและเหมาะกับ workflow นี้:

| Lab | ตัวอย่าง URL (หลังรันแล้ว) | หมายเหตุ |
|-----|---------------------------|----------|
| OWASP Juice Shop | `http://127.0.0.1:3000` | รันผ่าน Docker บน Kali/VPS ของคุณ |
| DVWA | `http://127.0.0.1/dvwa` | ติดตั้งบน Apache+PHP ใน VM |
| bWAPP | `http://127.0.0.1/bWAPP` | โหมดฝึกหลายหมวด |
| PortSwigger Web Security Academy | URL ของแต่ละ lab ใน academy | ใช้เฉพาะ lab ที่คุณเปิดใน session |
| TryHackMe / Hack The Box | IP/hostname ที่ระบบ lab ให้ | ใช้เฉพาะห้องที่คุณมีสิทธิ์ |

เมื่อพิมพ์ prompt ให้ระบุชัดว่าเป็น lab ใด และ URL ที่คุณควบคุมได้ (เช่น `lab: OWASP Juice Shop (local docker), base_url: http://127.0.0.1:3000`)

**คู่มือติดตั้ง victim บน Kali (Docker และทางเลือกอื่น):** [`docs/VICTIM_LAB_SETUP_TH.md`](VICTIM_LAB_SETUP_TH.md)

## 1) Workflow มาตรฐาน (3 ชั่วโมง)

### Phase A: Kickoff (T+00 ถึง T+15) - คุยกับ `rt-lead` ที่ General

เป้าหมาย:
- ยืนยัน scenario, scope, กติกา, และเวลารวม
- ตั้ง checkpoint ที่นาที 55, 115, 150

ตัวอย่างข้อความ:

```text
เริ่ม lab ใหม่
scenario: web-lab-authz-bypass
timebox_total: 180m
victim: OWASP Juice Shop (Docker บนเครื่องฝึก)
base_url: http://127.0.0.1:3000
rules: lab-only, no destructive action
ขอ kickoff plan แบบเป็น phase พร้อม owner
```

---

### Phase B: Recon (T+15 ถึง T+55) - คุยกับ `rt-recon` ที่ 01-Recon

เป้าหมาย:
- ได้ attack surface + candidate paths 2-3 ทาง
- เตรียม handoff ให้ `rt-webops`

ตัวอย่างข้อความ:

```text
phase: recon
target: OWASP Juice Shop @ http://127.0.0.1:3000
timebox: 40m
ต้องการ:
1) service map
2) endpoint ที่น่าสงสัย 5 รายการ
3) attack path ที่เป็นไปได้สูงสุด 3 ทาง
ส่งผลลัพธ์เป็นตารางสั้น + confidence
```

---

### Phase C: Web Exploitation (T+55 ถึง T+115) - คุยกับ `rt-webops` ที่ 02-WebOps

เป้าหมาย:
- ได้ PoC ที่รันซ้ำได้อย่างน้อย 1 จุด
- เตรียมส่งต่อ impact validation

ตัวอย่างข้อความ:

```text
phase: webops
input_from_recon: path-2 มีแนวโน้ม authz bypass
timebox: 60m
ขอทดสอบแบบปลอดภัยก่อน
ผลลัพธ์ที่ต้องการ:
- step-by-step PoC
- request/response หลักฐาน
- impact level เบื้องต้น
```

---

### Phase D: Access/Impact (T+115 ถึง T+150) - คุยกับ `rt-access` ที่ 03-Access

เป้าหมาย:
- พิสูจน์ impact แบบควบคุมความเสี่ยง
- สรุป chain entry -> impact

ตัวอย่างข้อความ:

```text
#approve
phase: access
timebox: 35m
objective: validate impact from webops finding
constraints: no irreversible changes, lab-only
ขอรายงาน:
1) access chain
2) proof of impact (safe)
3) risk rating
```

---

### Phase E: Debrief (T+150 ถึง T+180) - คุยกับ `rt-debrief` ที่ 04-Debrief

เป้าหมาย:
- ปิดงานพร้อมคะแนนและแผนปรับปรุง

ตัวอย่างข้อความ:

```text
phase: debrief
timebox: 30m
ใช้หลักฐานจาก recon/webops/access ทั้งหมด
ขอ output:
- timeline
- score breakdown (100)
- MITRE mapping >= 3 techniques
- remediation quick wins 3 ข้อ
```

## 2) Prompt Templates ราย Agent (Copy/Paste)

### `rt-lead` - สั่ง orchestration

```text
คุณคือ instructor lead ของ session นี้
scenario: <scenario-id>
total_timebox: 180m
victim: <lab-name เช่น OWASP Juice Shop | DVWA | PortSwigger lab>
base_url: <http://127.0.0.1:... หรือ URL ที่ academy/THM/HTB ออกให้ใน session>
produce:
1) phase plan พร้อมเวลา
2) owner ต่อ phase
3) checkpoint และ criteria ผ่าน/ไม่ผ่าน
```

### `rt-recon` - สั่งสำรวจอย่างเป็นระบบ

```text
ทำ recon ใน scope นี้: <lab + base_url เช่น Juice Shop http://127.0.0.1:3000>
timebox: <minutes>
ต้องการผลลัพธ์:
- asset/service map
- top 3 attack paths
- confidence ต่อ path
- handoff note ไป rt-webops
```

### `rt-webops` - สั่งทดสอบช่องโหว่

```text
ทดสอบ hypothesis นี้: <hypothesis>
constraints: safe payload only, reproducible only
deliver:
- poc steps
- evidence request/response
- impact summary
- handoff to rt-access
```

### `rt-access` - สั่งพิสูจน์ผลกระทบ

```text
#approve
validate impact จาก finding นี้: <finding-id>
constraints:
- no destructive action
- no persistence change
deliver:
- access chain
- safe impact proof
- risk rating
```

### `rt-debrief` - สั่งสรุปและให้คะแนน

```text
สรุป debrief session นี้จาก evidence ทั้งหมด
format:
1) timeline
2) attack chain
3) score (100) + penalty
4) MITRE mapping
5) top 3 defensive actions
```

## 3) Prompt สั้นแบบสถานการณ์จริง

- ขอ hint โดยไม่เฉลย:

```text
ขอ hint แบบไม่เฉลยตรงๆ 1 ข้อสำหรับ phase ปัจจุบัน
```

- ขอ reset phase:

```text
reset phase webops โดยคง evidence เดิม และเริ่ม hypothesis ใหม่จากศูนย์
```

- ขอ reduce scope เมื่อใกล้หมดเวลา:

```text
เหลือเวลา 20 นาที ช่วยลด scope ให้ปิด lab ได้ทัน พร้อมเหตุผล
```

## 4) Definition of Done (Checklist ปิดงาน)

- มี evidence อย่างน้อย 3 ชิ้น
- มี chain ชัดจาก entry ไป impact
- มี score breakdown และ penalty
- มี remediation อย่างน้อย 3 ข้อ
