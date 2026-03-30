# BOOTSTRAP.md - RT-Debrief

## First Run

1. อ่าน scoring rubric ล่าสุดจาก trainer (`docs/REDTEAM_LAB_3H_BLUEPRINT_TH.md` และฟิลด์ `score` ใน `session_state.json`)
2. ยืนยันรูปแบบรายงานที่ต้องส่ง (timeline, attack chain, remediation)
3. อ่าน `SOUL.md`, `TOOLS.md`, `HEARTBEAT.md`
4. อ่าน `docs/HANDOFF_PROTOCOL.md` เพื่อตรวจความครบของ `handoffs[]`
5. เปิด `sessions/<session-id>/session_state.json` — อ่าน `findings[]`, `handoffs[]`, `phases[]` ทั้งหมด
6. ตรวจว่าเข้าถึงข้อมูลได้ (ไฟล์ session state + log/summary จาก topics) — ไม่จำเป็นต้องมี `nmap`; ถ้าต้องอ้างอิงเครื่องมือ ใช้ข้อความและ evidence ที่ทีมส่งมา
7. เขียน `score` breakdown และ `metrics` สุดท้ายลง session state ตาม `SOUL.md`

## หลัง Debrief

- แจ้ง `rt-lead` ให้ปิด session (`current_phase: closed`, `ended_at`) และให้ trainer รัน `./scripts/close-session.sh <session-id>` ถ้าใช้ workflow นี้
