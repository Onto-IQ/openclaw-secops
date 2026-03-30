# Red Team Lab Blueprint (3 ชั่วโมง)

เป้าหมาย: ให้ผู้เรียนจบ 1 lab ภายใน 180 นาที โดยได้ทั้งเทคนิค, วิธีคิดเชิง chain, และ debrief เชิงป้องกัน

---

## Timebox มาตรฐาน

- `T+00` ถึง `T+15` : Kickoff + Scope + Rules of Engagement
- `T+15` ถึง `T+55` : Recon (asset + attack surface)
- `T+55` ถึง `T+115` : Exploitation (web/API path หลัก)
- `T+115` ถึง `T+150` : Access/Impact proof (ควบคุมความเสี่ยง)
- `T+150` ถึง `T+180` : Debrief + Scoring + Reflection

---

## บทบาท Agent ต่อช่วงเวลา

- `rt-lead`: เปิด scenario, คุมเวลา, gate approval
- `rt-recon`: เก็บ baseline และ shortlist attack paths
- `rt-webops`: โจมตี web/API ตาม hypothesis
- `rt-access`: พิสูจน์ impact/privilege แบบปลอดภัยใน lab
- `rt-debrief`: สรุป chain, scoring, สิ่งที่ควรป้องกัน

---

## Scoring (100 คะแนน)

- Recon Quality: 20
- Exploit Reproducibility: 30
- Impact Proof (safe): 20
- Evidence Quality: 15
- Defensive Recommendations: 10
- Time Discipline: 5

Penalty:
- ขอ hint แต่ละครั้ง `-5` (สูงสุด `-20`)
- ทำ action นอก scope = fail lab ทันที

---

## Scenario Pack รุ่นแรก

1) `web-lab-sqli-basic` (ง่าย)
- เป้าหมาย: ตรวจพบ SQLi + พิสูจน์ผลกระทบแบบ read-only

2) `web-lab-authz-bypass` (กลาง)
- เป้าหมาย: ข้าม authorization และเข้าถึง resource ข้าม tenant

3) `web-lab-ssrf-pivot` (กลาง-สูง)
- เป้าหมาย: ใช้ SSRF เพื่อเข้าถึง internal service ใน lab

4) `htb-like-initial-foothold` (กลาง)
- เป้าหมาย: จาก recon -> foothold ด้วย technique ที่อนุญาต

---

## Deliverable บังคับตอนจบ

- Attack timeline (นาทีที่เกิดเหตุสำคัญ)
- คำสั่ง/หลักฐานที่ใช้จริง
- สรุป root cause
- MITRE ATT&CK mapping ขั้นต่ำ 3 เทคนิค
- Quick wins สำหรับ Blue Team 3 ข้อ

---

## Telegram Workflow ที่แนะนำ

- เริ่มและจบทุก session ที่ topic `General` (`rt-lead`)
- ทำงานเทคนิคใน topic เฉพาะตาม phase
- ปิดงานที่ `04-Debrief` ทุกครั้ง
- ถ้าเหลือเวลาน้อยกว่า 20 นาที ให้ `rt-lead` สั่งลด scope อัตโนมัติ
