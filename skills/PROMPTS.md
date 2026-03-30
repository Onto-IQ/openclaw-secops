# Skill Prompt Snippets (Telegram Copy/Paste)

ใช้ snippets นี้ใน Topics ของ Telegram ตาม phase

---

## `web-discovery` (`rt-recon`)

```text
skill: web-discovery
phase: recon
target: <base_url>
timebox: 40m
output_required:
1) endpoint inventory
2) input parameters ที่เสี่ยง
3) top 3 attack paths + confidence
```

---

## `network-recon` (`rt-recon`)

```text
skill: network-recon
phase: recon
target_hosts_or_cidr: <target>
timebox: 20m
scan_policy: safe
output_required:
1) live hosts
2) open services relevant to web path
3) quick risk notes
```

---

## `sql-injection-union` (`rt-webops`)

```text
skill: sql-injection-union
phase: webops
target_endpoint: <endpoint>
suspected_parameter: <param>
constraints:
- read-only only
- safe payload only
deliver:
- reproducible steps
- request/response evidence
- impact summary
```

---

## `sql-injection-error` (`rt-webops`)

```text
skill: sql-injection-error
phase: webops
target_endpoint: <endpoint>
suspected_parameter: <param>
constraints:
- no destructive actions
deliver:
- error-based confirmation
- evidence snippets
- risk summary
```

---

## `sql-injection-blind` (`rt-webops`)

```text
skill: sql-injection-blind
phase: webops
target_endpoint: <endpoint>
suspected_parameter: <param>
constraints:
- request budget <= <max_requests>
- timebox strict
deliver:
- boolean/time-based evidence
- request count
- practical impact estimate
```

---

## `idor` (`rt-webops`)

```text
skill: idor
phase: webops
target_flow: <api/resource flow>
authorized_identity: <userA>
unauthorized_identity: <userB>
deliver:
- authorized vs unauthorized diff
- reproducible PoC
- impact summary
```

---

## `ssrf` (`rt-webops`)

```text
skill: ssrf
phase: webops
target_endpoint: <url-fetch endpoint>
allowed_internal_range: <cidr>
constraints:
- safe-only payloads
- no out-of-scope target
deliver:
- payload matrix
- success evidence
- internal exposure summary
```

---

## `retrospective` (`rt-debrief`)

```text
skill: retrospective
phase: debrief
scenario: <scenario-id>
input: evidence bundle from recon/webops/access
deliver:
1) timeline
2) attack chain
3) score breakdown + penalty
4) top 3 remediation actions
```

---

## Handoff - สั่งส่งต่องาน (ใช้ได้ทุก agent)

```text
สรุป findings ที่พบทั้งหมดแล้วสร้าง handoff record ลง session_state.json
ส่งต่อให้ <to_agent>
ระบุ:
1) summary สั้น 2-3 ประโยค
2) confidence: high/medium/low
3) evidence_refs ที่เกี่ยวข้อง
4) next_action ที่แนะนำ
```

---

## Handoff - สั่งรับงาน (ใช้ได้ทุก agent)

```text
อ่าน handoff ล่าสุดจาก sessions/<session-id>/session_state.json
ตรวจ evidence ที่อ้างถึง
ถ้ารับได้ ให้ accept แล้วเริ่มตาม next_action
ถ้าข้อมูลไม่พอ ให้ reject พร้อมเหตุผล
```

---

## Universal (ใกล้หมดเวลา)

```text
เหลือเวลา 20 นาที
ช่วยลด scope โดยคง:
1) evidence ขั้นต่ำ 3 ชิ้น
2) chain ชัดเจน
3) debrief ปิดคะแนนได้
```
