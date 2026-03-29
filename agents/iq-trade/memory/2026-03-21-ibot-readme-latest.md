# iBot README Summary - Latest Version

**Date:** 2026-03-21  
**Source:** `/root/.openclaw/workspace/finance/ibot/README.md`

---

## 🆕 New Features (ที่เพิ่มมาล่าสุด)

### 1. Circuit Breaker (ระบบเซฟตี้)
- ถ้า error ติดต่อกัน `MAX_CONSECUTIVE_ERRORS` (default 5) ครั้ง
- ระบบจะ **pause auto_execute ชั่วคราว**
- มี exponential backoff (สูงสุด 300 วินาที)
- Reset counter เมื่อสแกนสำเร็จ

### 2. Multi-Position Support
- `MAX_OPEN_POSITIONS` — จำกัดจำนวน position เปิดพร้อมกัน (default 3)
- `MAX_TOTAL_EXPOSURE_PCT` — ถ้า allocated ≥ 75% ของ balance → ไม่เปิดไม้ใหม่
- `ALLOW_SAME_SYMBOL_POSITIONS` — อนุญาตหลาย position ต่อ symbol หรือไม่

### 3. Available vs Allocated Capital
- **Available** = USDT บน Binance (free + locked) - มูลค่า position เปิดใน DB
- **Allocated** = มูลค่ารวมของ positions ที่เปิดอยู่
- Auto-sizing ใช้ **available capital** ไม่ใช่ balance ทั้งหมด

### 4. Equity Snapshots
- ตารางใหม่: `equity_snapshots`
- บันทึก balance, allocated, realized PnL สะสม, drawdown, recovery
- Trigger: ปิดเทรด + ทุก ~1 ชม. ขณะบอทรัน

### 5. Testnet ↔ Mainnet Isolation
- แต่ละแถว `trades` มี `is_testnet` field
- API `/api/status`, `/api/trades` กรองตาม `BINANCE_TESTNET` ปัจจุบัน
- ไม่ปน testnet กับ mainnet

### 6. Auto-Sizing Policy
- `/api/status` คืนฟิลด์ `auto_sizing` (สรุปนโยบาย)
- แสดง **Balance / Available / Allocated**
- Position count: `ปัจจุบัน/สูงสุด`

---

## 📊 API Endpoints (Updated)

| Endpoint | ข้อมูลที่คืน |
|----------|--------------|
| `/api/status` | balance, available, allocated, open positions (count/max), today PnL, auto_execute, auto_sizing |
| `/api/positions` | OPEN positions + mark price จาก Binance |
| `/api/signals` | Last scan จาก `console_snapshot` |
| `/api/trades` | Recent trades (กรองตาม testnet/mainnet) |
| `/api/emergency` | Kill switch |
| `/api/diagnose` | Binance ping → time → get_account |

---

## ⚙️ Env Vars (ใหม่)

| ตัวแปร | ค่าเริ่มต้น | ความหมาย |
|--------|-------------|----------|
| `MAX_OPEN_POSITIONS` | 3 | จำกัดจำนวน position เปิดพร้อมกัน |
| `MAX_TOTAL_EXPOSURE_PCT` | 0.75 | % สูงสุดของ balance ที่ allocated |
| `ALLOW_SAME_SYMBOL_POSITIONS` | false | อนุญาตหลาย position ต่อ symbol |
| `MAX_CONSECUTIVE_ERRORS` | 5 | Circuit breaker threshold |

---

## 🗄️ Database Models (Updated)

| Table | รายละเอียด |
|-------|-----------|
| `trades` | เพิ่ม `is_testnet`, `orderListId` สำหรับ OCO |
| `equity_snapshots` | **ใหม่** — บันทึก equity history, drawdown, recovery |
| `system_status` | มี `allocated_usdt`, `available_usdt` |
| `bot_logs` | ใช้สำหรับ circuit breaker alerts |

---

## 📈 สิ่งที่ต้องอัปเดตใน Telegram Report

1. ✅ **Circuit breaker status** — ถ้า paused ให้แจ้งเตือน
2. ✅ **Position count** — แสดง `current/max` (เช่น 2/3)
3. ✅ **Available/Allocated** — แยกจาก balance ทั้งหมด
4. ✅ **Equity snapshot** — drawdown จาก peak
5. ✅ **Testnet/Mainnet indicator** — แสดง mode ปัจจุบัน

---

## 🔗 Code Map (สำคัญ)

| ไฟล์ | หน้าที่ |
|------|--------|
| `src/ibot/bot/core.py` | Circuit breaker, equity snapshots, OCO |
| `src/ibot/execution/auto_sizing.py` | Available vs allocated calculation |
| `src/ibot/database/crud.py` | `record_equity_snapshot`, `get_equity_history` |
| `src/ibot/json_time.py` | UTC `Z` timestamps |

---

**หมายเหตุ:** Equity snapshots ใช้สำหรับวิเคราะห์ย้อนหลัง / รายงานในอนาคต
