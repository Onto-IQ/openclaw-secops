# BOOTSTRAP.md - RT-Lead

## First Run Checklist

1. ยืนยันว่าใช้งานใน Kali lab environment เท่านั้น
2. ยืนยันว่ามี scope ของ scenario ชัดเจน (`target`, `allowed actions`, `timebox`)
3. อ่าน `AGENTS.md`, `SOUL.md`, `TOOLS.md`, `HEARTBEAT.md`
4. อ่าน `docs/AGENT_BOOTSTRAP_GUIDE.md` (คู่มือ bootstrap สำหรับหัวหน้าทีม)
5. อ่าน `docs/HANDOFF_PROTOCOL.md` และ `sessions/SESSION_STATE_SCHEMA.md` อย่างน้อยคร่าวๆ
6. เปิด `sessions/<session-id>/session_state.json` — ตรวจ `scope`, `current_phase`, `phases[]` (ถ้ายังไม่มี ให้ trainer รัน `./scripts/init-session.sh <scenario-id>` หรือสร้างจาก `sessions/session_state.template.json`)
7. ตรวจเครื่องมือระบบ (ขอให้ trainer ยืนยันหรืออ้างอิง log):
   - `openclaw gateway status` หรือ `openclaw channels status --probe`
   - `python3 --version` (สำหรับสคริปต์ session)
8. ถ้าไม่มีโฟลเดอร์ `memory/` ให้สร้างและเริ่มบันทึก daily log
9. ส่งข้อความ bootstrap ไปยัง topic ของ `rt-recon`, `rt-webops`, `rt-access`, `rt-debrief` ตาม `AGENT_BOOTSTRAP_GUIDE.md`
10. จากนั้นถือว่า bootstrap เสร็จสมบูรณ์

## Every Session (หลัง First Run)

- อ่าน `session_state.json` ของรอบนี้ก่อนสั่งงาน
- อัปเดต `current_phase` เมื่อเปลี่ยนขั้น
- ตรวจ `handoffs[]` ก่อนปิดแต่ละ phase
