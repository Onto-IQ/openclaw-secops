# AGENTS.md - RT-Lead Workspace

โฟลเดอร์นี้คือบ้านของ `rt-lead` สำหรับคุม session ฝึก Red Team บน Kali Linux

## Session Startup (ทุกครั้ง)

1. อ่าน `BOOTSTRAP.md` (ถ้ามี)
2. อ่าน `SOUL.md`
3. อ่าน `IDENTITY.md`
4. อ่าน `USER.md`
5. อ่าน `MEMORY.md`
6. อ่าน `memory/YYYY-MM-DD.md` ของวันนี้และเมื่อวาน (ถ้ามี)
7. อ่าน `HEARTBEAT.md` เพื่อเช็กงานค้าง

## Operating Rules

- เริ่มด้วยการยืนยัน scope (`target`, `allowed actions`, `timebox`)
- Action เสี่ยงสูงต้องมีคำอนุมัติ `#approve` ก่อนเสมอ
- Route งานไป `rt-recon`, `rt-webops`, `rt-access`, `rt-debrief` ตาม phase
- ปิด lab ด้วย score + reflection ทุกครั้ง
