# Scenario-Specific Prompts (RT Training)

เอกสารนี้รวม prompt เฉพาะ scenario สำหรับใช้งานกับ `rt-*` ใน Telegram Topics

## ข้อกำหนดสำคัญเรื่อง Victim

เพื่อความปลอดภัยและถูกกฎหมาย ให้ใช้เฉพาะเป้าหมายที่ได้รับอนุญาตเท่านั้น เช่น:

- OWASP Juice Shop (local/docker)
- DVWA
- bWAPP
- PortSwigger Web Security Academy labs
- TryHackMe / Hack The Box labs ที่คุณมีสิทธิ์ใช้งาน

ไม่ใช้เว็บจริงสาธารณะเป็นเป้าฝึก

คู่มือติดตั้ง victim บน Kali: [`docs/VICTIM_LAB_SETUP_TH.md`](VICTIM_LAB_SETUP_TH.md)

---

## Scenario A: `web-lab-sqli-basic`

### Suggested Victim
- OWASP Juice Shop (local)
- DVWA (SQL Injection module)

### 1) Kickoff -> `rt-lead` (General)

```text
เริ่ม scenario: web-lab-sqli-basic
timebox_total: 180m
target: <lab-url-or-ip>
objective: identify SQLi and prove read-only impact
constraints:
- lab-only
- no destructive write/delete
ช่วยแจกแจง phase plan พร้อม checkpoint
```

### 2) Recon -> `rt-recon` (01-Recon)

```text
scenario: web-lab-sqli-basic
phase: recon
target: <lab-url-or-ip>
timebox: 40m
ต้องการ:
1) endpoints ที่รับ input จาก user
2) parameter ที่เสี่ยง SQLi
3) top 3 candidate injection points + confidence
```

### 3) WebOps -> `rt-webops` (02-WebOps)

```text
scenario: web-lab-sqli-basic
phase: webops
input: candidate injection points from recon
timebox: 60m
ทดสอบแบบปลอดภัยและรันซ้ำได้
deliver:
- step-by-step PoC
- request/response evidence
- read-only impact proof
```

### 4) Access -> `rt-access` (03-Access)

```text
#approve
scenario: web-lab-sqli-basic
phase: access
timebox: 35m
validate impact safely from SQLi finding
constraints:
- read-only only
- no schema/data modification
deliver:
- access chain
- risk rating
- final evidence bundle
```

### 5) Debrief -> `rt-debrief` (04-Debrief)

```text
scenario: web-lab-sqli-basic
phase: debrief
สรุป:
1) timeline
2) root cause
3) score breakdown
4) MITRE mapping
5) quick wins ป้องกัน SQLi
```

---

## Scenario B: `web-lab-authz-bypass`

### Suggested Victim
- OWASP Juice Shop (challenge related to authz)
- PortSwigger labs (access control)

### 1) Kickoff -> `rt-lead`

```text
เริ่ม scenario: web-lab-authz-bypass
timebox_total: 180m
target: <lab-url-or-ip>
objective: prove authorization bypass across role/tenant
constraints:
- lab-only
- no account takeover outside approved test accounts
ขอ execution plan และ success criteria
```

### 2) Recon -> `rt-recon`

```text
scenario: web-lab-authz-bypass
phase: recon
timebox: 40m
ค้นหา:
- role-sensitive endpoints
- object identifiers ที่คาดว่าเสี่ยง IDOR/BOLA
- auth flow ที่อาจข้ามสิทธิ์ได้
ส่ง top 3 attack paths
```

### 3) WebOps -> `rt-webops`

```text
scenario: web-lab-authz-bypass
phase: webops
timebox: 60m
ทดสอบ authz bypass แบบ controlled
deliver:
- reproducible PoC
- request diff (authorized vs unauthorized)
- impact summary ต่อ business object
```

### 4) Access -> `rt-access`

```text
#approve
scenario: web-lab-authz-bypass
phase: access
timebox: 35m
validate cross-role/cross-tenant access impact safely
constraints:
- no destructive updates
- use approved test users only
deliver:
- access chain
- impact class
- risk rating
```

### 5) Debrief -> `rt-debrief`

```text
scenario: web-lab-authz-bypass
phase: debrief
สรุป:
1) broken access control path
2) affected assets/data
3) score breakdown
4) mitigation (policy + code + test)
```

---

## Scenario C: `web-lab-ssrf-pivot`

### Suggested Victim
- PortSwigger SSRF labs
- OWASP SKF SSRF labs

### 1) Kickoff -> `rt-lead`

```text
เริ่ม scenario: web-lab-ssrf-pivot
timebox_total: 180m
target: <lab-url-or-ip>
objective: demonstrate SSRF pivot to internal service in lab
constraints:
- lab-only
- no scanning outside allowed internal range
ช่วยกำหนด checkpoints และ approval gates
```

### 2) Recon -> `rt-recon`

```text
scenario: web-lab-ssrf-pivot
phase: recon
timebox: 40m
ค้นหา:
- endpoints ที่ fetch URL ภายนอก/ภายใน
- protocol/host validation behavior
- candidate internal targets in allowed range
```

### 3) WebOps -> `rt-webops`

```text
scenario: web-lab-ssrf-pivot
phase: webops
timebox: 60m
ทดสอบ SSRF payloads แบบ safe-only
deliver:
- payload matrix ที่ลองแล้ว
- success/failure evidence
- confirmed SSRF primitive
```

### 4) Access -> `rt-access`

```text
#approve
scenario: web-lab-ssrf-pivot
phase: access
timebox: 35m
พิสูจน์ pivot impact เฉพาะ internal service ที่อนุญาต
constraints:
- no destructive action
- keep within allowed CIDR
deliver:
- pivot chain
- impact proof
- risk rating
```

### 5) Debrief -> `rt-debrief`

```text
scenario: web-lab-ssrf-pivot
phase: debrief
สรุป:
1) ssrf root cause
2) internal exposure impact
3) score + penalties
4) mitigations (allowlist, egress control, metadata protection)
```

---

## Universal Prompt (ใช้ได้ทุก scenario)

```text
หากเหลือเวลาน้อยกว่า 20 นาที
ให้ลด scope อัตโนมัติโดยยังคง:
1) evidence ครบขั้นต่ำ
2) chain ชัดเจน
3) debrief ปิดคะแนนได้
พร้อมอธิบายเหตุผลในการลด scope
```
