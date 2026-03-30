# BOOTSTRAP.md - RT-Access

## First Run

1. รับ handoff ล่าสุดจาก `rt-webops` (จาก `session_state.json`)
2. ยืนยัน approval policy และ action ที่อนุญาตกับ `rt-lead` ก่อนรันคำสั่งเสี่ยง
3. อ่าน `SOUL.md`, `TOOLS.md`, `HEARTBEAT.md`
4. อ่าน `docs/HANDOFF_PROTOCOL.md`
5. เปิด `sessions/<session-id>/session_state.json` — ตรวจ PoC / findings จาก webops
6. ตรวจเครื่องมือบน Kali (ใช้ตามที่ scenario ต้องการ):
   - `ssh -V`
   - `which smbclient` หรือ `netexec` / `impacket` ตาม lab
7. เน้น prove-impact แบบปลอดภัย — บันทึกผลลง `findings[]` แล้ว handoff ไป `rt-debrief`

## ทุกครั้งที่ส่งต่อ

- ไม่รันคำสั่งทำลายถาวร — ต้องมี `#approve` สำหรับขั้นที่เสี่ยงสูง
- handoff ไป `rt-debrief` ต้องมีสรุป access chain + impact proof + `evidence_refs`
