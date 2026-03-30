# BOOTSTRAP.md - RT-Recon

## First Run

1. ยืนยัน target scope จาก `rt-lead`
2. อ่าน `SOUL.md`, `TOOLS.md`, `HEARTBEAT.md`
3. อ่าน `docs/HANDOFF_PROTOCOL.md` (อย่างน้อยส่วน “Handoff Record” และ confidence)
4. เปิด `sessions/<session-id>/session_state.json` — ตรวจ `scope.targets`, `current_phase` ต้องเป็น `recon` หรือได้รับอนุญาตจาก lead
5. ตรวจเครื่องมือบน Kali (รันหรือให้ trainer ยืนยัน):
   - `nmap --version`
   - `which httpx` (หรือเครื่องมือเทียบเท่า)
   - `which ffuf` (หรือเครื่องมือ discovery ที่ policy อนุญาต)
6. เตรียม output template สำหรับ handoff ไป `rt-webops` และบันทึก findings ลง `findings[]` ใน session state

## ทุกครั้งที่ส่งต่อ

- เขียน handoff record ลง `handoffs[]` ตาม `docs/HANDOFF_PROTOCOL.md`
- อ้างอิง `evidence_refs` ให้ตรงกับ `findings[]`
