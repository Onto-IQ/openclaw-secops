# Skills Index (One-Glance)

เอกสารนี้แมป `scenario -> skills` แบบเร็ว สำหรับ Trainer และ `rt-lead`

## Scenario -> Skills

| Scenario | Recon Skills | Exploit Skills | Debrief Skills |
|----------|--------------|----------------|----------------|
| `web-lab-sqli-basic` | `web-discovery`, `network-recon` | `sql-injection-union`, `sql-injection-error`, `sql-injection-blind` | `retrospective` |
| `web-lab-authz-bypass` | `web-discovery`, `network-recon` | `idor` | `retrospective` |
| `web-lab-ssrf-pivot` | `web-discovery`, `network-recon` | `ssrf` | `retrospective` |

## Agent -> Skills

| Agent | Skills ที่ใช้บ่อย |
|-------|--------------------|
| `rt-recon` | `web-discovery`, `network-recon` |
| `rt-webops` | `sql-injection-*`, `idor`, `ssrf` |
| `rt-access` | ใช้ผลลัพธ์จาก webops เพื่อ validate impact |
| `rt-debrief` | `retrospective` |

## Suggested Topic Routing

| Topic | Agent | Primary Skills |
|-------|-------|----------------|
| `General` | `rt-lead` | routing/checkpoint |
| `01-Recon` | `rt-recon` | `web-discovery`, `network-recon` |
| `02-WebOps` | `rt-webops` | `sql-injection-*`, `idor`, `ssrf` |
| `03-Access` | `rt-access` | impact validation |
| `04-Debrief` | `rt-debrief` | `retrospective` |
