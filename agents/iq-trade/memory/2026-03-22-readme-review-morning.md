# iBot README Review - 2026-03-22 (เช้า)

**Time:** 07:47 UTC

---

## ✅ สรุปการตรวจสอบ README ล่าสุด

### 1. จุดสำคัญที่ต้องรู้ (จาก README)

**Mean Reversion (MR) Strategy:**
- ใช้กลยุทธ์ MR สำหรับ PAXG เท่านั้น
- รหัสสัญญาณ: MR_ELIGIBLE, MR_BLOCK_WEEKEND, MR_BLOCK_ADX, MR_WAIT_REBOUND
- `eligible` + `MR_ELIGIBLE` = auto-BUY condition

**MR Code Definitions:**
| รหัส | ความหมาย |
|------|----------|
| MR_ELIGIBLE | Rebound จาก oversold + ADX ≤ threshold → พร้อม auto-BUY |
| MR_BLOCK_WEEKEND | สุดสัปดาห์ (ไม่ใช่ Emergency kill) |
| MR_BLOCK_ADX | ตลาดแรง (ADX > threshold) |
| MR_WAIT_REBOUND | อยู่ใน range แต่ยังไม่ rebound |

**เอกสาร Canonical:**
1. README (agent block + MR table)
2. docs/ARCHITECTURE.md
3. docs/INDICATORS_AND_SIGNALS.md (MR console codes §6)

---

### 2. การเปลี่ยนแปลงที่พบ

**Equity Snapshots:**
- มีคอลัมน์ `is_testnet` เพิ่มเข้ามา
- แยก peak/DD ระหว่าง Testnet กับ Mainnet
- ต้องกรองตาม `BINANCE_TESTNET` ในรายงาน

**Testnet/Mainnet Isolation:**
- ทุกตาราง (trades, equity_snapshots) มี `is_testnet`
- รายงานต้องกรองตาม mode ปัจจุบัน

---

### 3. Telegram Reporter อัปเดตแล้ว

**การแก้ไขล่าสุด:**
- ✅ Filter `equity_snapshots` by `is_testnet`
- ✅ Filter `recent_trades` by `is_testnet`
- ✅ Filter `performance_stats` by `is_testnet`
- ✅ Filter `open_positions` by `is_testnet` (มีแล้ว)

**Commit:** b9ebd46 — fix(telegram_reporter): Add is_testnet filtering to all trade/equity queries

---

### 4. Red Lines (จาก README)

- **Secrets:** ห้าม commit API keys
- **DB:** หลีกเลี่ยง `reset_ibot_db` ถ้าไม่จำเป็น
- **Parity:** live screener ใช้ prior-bar indicators; backtest ใช้ `shift(1)` — ห้ามลบออก

---

### 5. Agent Checklist (ก่อนจบงาน)

- [ ] รัน `PYTHONPATH=src pytest -q` ถ้าเปลี่ยน logic
- [ ] ถ้าเพิ่ม/เปลี่ยน enum ต้องเช็ค `init_db()`
- [ ] ไม่มี secrets ใน code

---

## 🎯 สรุป

README ไม่มีการเปลี่ยนแปลงใหญ่จากครั้งก่อน แต่ตรวจพบว่า `equity_snapshots` มี `is_testnet` ซึ่ง Telegram Reporter ได้อัปเดตกรองแล้ว

**พร้อมใช้งาน!** ✅
