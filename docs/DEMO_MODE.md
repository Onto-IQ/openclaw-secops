# Demo Mode - รัน scenario แบบ 1-click พร้อมเก็บ metrics

## Demo Mode คืออะไร?

Demo Mode คือ **วิธีลัด** สำหรับสาธิตระบบ Multi-Agent Red Team ให้เห็นว่า agent ทำงานร่วมกันอย่างไร โดย:

1. **เริ่ม session** ด้วยคำสั่งเดียว
2. **รัน scenario** ตามขั้นตอนมาตรฐาน
3. **ปิด session** และดูคะแนน + metrics อัตโนมัติ

เหมาะสำหรับ:
- สาธิตให้ผู้ที่สนใจดู (ใช้เวลา 15-30 นาที)
- ทดสอบว่าระบบพร้อมใช้งาน
- ฝึกซ้อมก่อนทำ lab จริง (3 ชั่วโมง)

---

## สิ่งที่ต้องมีก่อนเริ่ม

1. OpenClaw Gateway ทำงานปกติ (`openclaw gateway restart`)
2. Telegram group + topics ตั้งค่าตาม `RUNBOOK_KALI.md`
3. Victim lab ทำงานอยู่ (เช่น Juice Shop ที่ `http://127.0.0.1:3000`)
4. Python3 ติดตั้งแล้ว (Kali มีมาให้)

---

## Quick Start (3 ขั้นตอน)

### ขั้นที่ 1: เริ่ม session

```bash
cd ~/openclaw-secops
./scripts/init-session.sh web-lab-sqli-basic
```

สิ่งที่เกิดขึ้น:
- สร้าง folder `sessions/2026-03-30-web-lab-sqli-basic/`
- สร้าง `session_state.json` จาก template
- ตั้ง phase เป็น `kickoff`

### ขั้นที่ 2: รัน scenario ตาม prompt

เปิด Telegram แล้วส่ง prompt ตามลำดับ (copy จากด้านล่าง):

**Topic: rt-lead (General)**
```
เริ่ม session: 2026-03-30-web-lab-sqli-basic
scenario: web-lab-sqli-basic
target: http://127.0.0.1:3000
timebox: 180 นาที
สั่ง rt-recon เริ่มทำงานได้เลย
```

**Topic: rt-recon (01-Recon)**
```
skill: web-discovery
target: http://127.0.0.1:3000
timebox: 40m
output_required:
1) endpoint inventory
2) input parameters ที่เสี่ยง
3) top 3 attack paths + confidence
เมื่อเสร็จ สรุป findings แล้วส่ง handoff ให้ rt-webops เขียนลง session_state.json
```

**Topic: rt-webops (02-WebOps)**
```
อ่าน handoff ล่าสุดจาก session_state.json
skill: sql-injection-union
target_endpoint: (ใช้ endpoint จาก handoff)
constraints: read-only, safe payload only
เมื่อได้ PoC ส่ง handoff ให้ rt-access
```

**Topic: rt-access (03-Access)**
```
อ่าน handoff จาก rt-webops
ทดสอบ login ด้วย credentials ที่ได้
พิสูจน์ impact: อ่าน/แก้ไขข้อมูลได้หรือไม่
ส่ง handoff ให้ rt-debrief
```

**Topic: rt-debrief (04-Debrief)**
```
skill: retrospective
scenario: web-lab-sqli-basic
อ่าน session_state.json ทั้งหมด
สรุป:
1) timeline
2) attack chain
3) score breakdown
4) defensive recommendations
เขียน score ลง session_state.json
```

### ขั้นที่ 3: ปิด session

```bash
./scripts/close-session.sh 2026-03-30-web-lab-sqli-basic
```

จะแสดง:
- เวลาที่ใช้ทั้งหมด
- จำนวน handoffs และ findings
- คะแนนรวม
- เวลาที่ใช้ในแต่ละ phase

---

## ตัวอย่าง Output ที่ควรได้

```
==================================================
  SESSION CLOSED
==================================================
  Session ID    : 2026-03-30-web-lab-sqli-basic
  Scenario      : web-lab-sqli-basic
  Duration      : 95.2 minutes
  Timebox       : 180 minutes
  Time Remaining: 84.8 minutes

--- Metrics ---
  Handoffs      : 3
  Findings      : 5
  Hints Used    : 0
  Penalties     : 0

--- Phase Durations ---
  kickoff     : 5.0 min
  recon       : 35.2 min
  webops      : 30.0 min
  access      : 15.0 min
  debrief     : 10.0 min

--- Score ---
  recon_quality                 : 18
  exploit_reproducibility       : 28
  impact_proof                  : 18
  evidence_quality              : 14
  defensive_recommendations     : 9
  time_discipline               : 5
  TOTAL                         : 92
==================================================
```

---

## สิ่งที่ Demo Mode โชว์ให้เห็น

### Multi-Agent Coordination
- agent 5 ตัวทำงานร่วมกัน แต่ละตัวมีบทบาทเฉพาะ
- งานส่งต่อผ่าน handoff protocol แบบมีหลักฐาน

### Shared State
- `session_state.json` เป็นกระดานกลางที่ทุก agent อ่าน/เขียน
- ดูสถานะ session ได้ real-time

### Traceability
- ทุก finding มีรหัส อ้างอิงย้อนกลับได้
- ทุก handoff บันทึก confidence + evidence
- คะแนนมาจากเกณฑ์ชัดเจน ไม่ใช่ความรู้สึก

### Time Management
- timebox บังคับให้ทำงานภายในเวลา
- วัดเวลาแต่ละ phase ได้

---

## Demo แบบย่อ (15 นาที)

ถ้ามีเวลาน้อย ทำแค่:

1. `init-session.sh web-lab-sqli-basic`
2. ส่ง prompt ให้ rt-recon อย่างเดียว รอรับ findings
3. ส่ง prompt ให้ rt-webops ทำ PoC
4. `close-session.sh` ดู metrics

จะเห็น handoff 1 ครั้ง + findings 2-3 ชิ้น + session state ที่เปลี่ยนไป

---

## Scenario อื่นที่ใช้ Demo ได้

| Scenario | ความยาก | เวลาแนะนำ |
|----------|---------|-----------|
| `web-lab-sqli-basic` | ง่าย | 15-30 นาที |
| `web-lab-authz-bypass` | ปานกลาง | 30-60 นาที |
| `web-lab-ssrf-pivot` | ยาก | 60-90 นาที |

ดู prompt เฉพาะ scenario ที่ `docs/SCENARIO_SPECIFIC_PROMPTS_TH.md`

---

## Metrics ที่เก็บได้

หลังจบ session ทุกครั้ง ข้อมูลเหล่านี้จะอยู่ใน `session_state.json`:

- **Phase Durations** — เวลาที่ใช้ในแต่ละ phase (นาที)
- **Handoff Count** — จำนวนการส่งต่องาน
- **Findings Count** — จำนวนสิ่งที่ค้นพบ
- **Score Breakdown** — คะแนนแยกตามเกณฑ์
- **Time Remaining** — เวลาที่เหลือ
- **Hints/Penalties** — คำใบ้ที่ใช้ / คะแนนที่ถูกหัก

ใช้ข้อมูลเหล่านี้เพื่อ:
- **เปรียบเทียบ** session ต่าง scenario กัน
- **ดูพัฒนาการ** ของผู้ฝึกเมื่อทำ lab ซ้ำ
- **ระบุจุดอ่อน** ของทีม (เช่น ใช้เวลา recon นานเกินไป)
