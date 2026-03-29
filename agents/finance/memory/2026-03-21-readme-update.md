# 2026-03-21 - iBot README Review & Telegram Report Update

## ✅ สรุปงานที่ทำ

### 1. อ่าน iBot README ล่าสุด

**ฟีเจอร์ใหม่ที่พบ:**
- **Circuit Breaker** — หยุด auto-execute ชั่วคราวเมื่อ error ติดต่อกัน
- **Multi-Position Support** — จำกัดจำนวน position (MAX_OPEN_POSITIONS)
- **Available/Allocated Capital** — แยกเงินที่ใช้ได้ vs เงินที่จองแล้ว
- **Equity Snapshots** — บันทึก equity history, drawdown, recovery
- **Testnet/Mainnet Isolation** — ไม่ปน testnet กับ mainnet

**Env vars ใหม่:**
- `MAX_OPEN_POSITIONS=3`
- `MAX_TOTAL_EXPOSURE_PCT=0.75`
- `ALLOW_SAME_SYMBOL_POSITIONS=false`
- `MAX_CONSECUTIVE_ERRORS=5`

### 2. อัปเดต Telegram Reporter v2.1

**เพิ่มฟีเจอร์ในรายงาน:**
- ✅ **Mode Indicator** — 🧪 TESTNET / 💰 MAINNET
- ✅ **Circuit Breaker Alert** — แจ้งเตือนถ้าระบบ pause
- ✅ **Available/Allocated** — แยกยอดเงิน
- ✅ **Position Count** — แสดง current/max (เช่น 1/3)
- ✅ **Equity Snapshot** — drawdown %, recovery status
- ✅ **Dynamic Column Detection** — ทำงานได้ทั้ง schema เก่าและใหม่

**ไฟล์:** `scripts/telegram_reporter.py`

### 3. GitHub Commit

- Commit: `5881bfd` — feat(telegram_reporter): Add v2.1 features
- Repository: https://github.com/phakkhaphong/OntoIQ-ibot

### 4. บันทึกเอกสาร

- `memory/2026-03-21-ibot-readme-latest.md` — สรุป README
- `Obsidian/2026-03-21-telegram-report-v2.1.md` — คู่มือรายงาน
- `MEMORY.md` — อัปเดต improvements log

---

## 📊 ตัวอย่างรายงานที่ส่งแล้ว

รายงานถูกส่งเข้าช่อง Telegram นี้แล้ว (05:53 UTC) ประกอบด้วย:
- System Status: 🟢 RUNNING (Mode: AUTO)
- Position: 1/3 (BTCUSDT)
- Balance: 9,700.86 USDT
- Circuit Breaker: OK

---

## 🎯 Status
- ✅ README อ่านและสรุปแล้ว
- ✅ Telegram Reporter อัปเดตแล้ว
- ✅ Code push ขึ้น GitHub แล้ว
- ✅ รายงานทดสอบส่งสำเร็จ
