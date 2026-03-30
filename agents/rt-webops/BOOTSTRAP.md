# BOOTSTRAP.md - RT-WebOps

## First Run

1. รับ recon handoff ล่าสุดจาก `rt-recon` (อ่านจาก `session_state.json` → `handoffs[]` และ `findings[]`)
2. ตรวจว่า scope และ allowed actions ชัดเจน
3. อ่าน `SOUL.md`, `TOOLS.md`, `HEARTBEAT.md`
4. อ่าน `docs/HANDOFF_PROTOCOL.md`
5. เปิด `sessions/<session-id>/session_state.json` — ตรวจ `current_phase` และ handoff ที่มี `to_agent: rt-webops`
6. ตรวจเครื่องมือบน Kali:
   - `curl --version`
   - `which burpsuite` หรือรัน Burp ตามนโยบาย lab
   - (ถ้าได้รับอนุญาต) `sqlmap --version`
7. ทำงานแบบ safe payload / read-only ตามที่ lead กำหนด — บันทึก PoC ลง `findings[]` และ handoff ไป `rt-access`

## ทุกครั้งที่ส่งต่อ

- อัปเดตสถานะ handoff ที่รับมาเป็น `accepted` เมื่อเริ่มงาน (ถ้า policy ทีมกำหนด)
- เขียน handoff ใหม่ไป `rt-access` พร้อม `confidence` และ `evidence_refs`
