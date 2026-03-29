# iBot README Summary - Latest Version (MR/PAXG Focus)

**Date:** 2026-03-22  
**Source:** `/root/.openclaw/workspace/finance/ibot/README.md`

---

## 🆕 Major Changes (Mean Reversion + PAXG)

### 1. Strategy Shift: Mean Reversion (MR)

iBot เปลี่ยนจาก EMA Cross + RSI เป็น **Mean Reversion Strategy** สำหรับ **PAXG** (ทองคำ)

**รหัสสัญญาณใหม่ (MR Console Codes):**
| รหัส | ความหมาย | การเทรด |
|------|----------|---------|
| `MR_ELIGIBLE` | Rebound จาก oversold + ADX ≤ threshold | ✅ พร้อม Auto-BUY |
| `MR_BLOCK_WEEKEND` | สุดสัปดาห์ + SKIP_WEEKEND_SCREENER | 🚫 ไม่เทรด |
| `MR_BLOCK_ADX` | ตลาดแรง (ADX > threshold) | 🚫 ไม่เทรด |
| `MR_WAIT_REBOUND` | อยู่ใน range แต่ยังไม่ rebound | ⏳ รอ |

**ส่วนของ Signal เก่าที่เลิกใช้:**
- ~~`FULL_SIGNAL`~~ → `MR_ELIGIBLE`
- ~~`SOFT_SIGNAL`~~ → `MR_WAIT_REBOUND`
- ~~`WATCH`~~ → ไม่มีใน MR
- ~~`KILL_SWITCH`~~ → `MR_BLOCK_WEEKEND` หรือ `MR_BLOCK_ADX`

---

### 2. Focus: PAXG (PAX Gold)

**ค่าเริ่มต้น:**
- `SCAN_SYMBOLS` default = **PAXGUSDT** (แทน 5 coins เดิม)
- Manual order default = **PAXGUSDT**
- Strategy optimize สำหรับ PAXG โดยเฉพาะ

**เอกสารเพิ่มเติม:**
- `docs/PAXG_MR_OPTIMIZATION.md` - Grid-search summary สำหรับ PAXG

---

### 3. Signal Type Enum (Database)

**เพิ่ม:** `SignalType.MR_ENTRY` สำหรับบันทึกออเดอร์จาก auto-BUY

**Migration:**
```bash
PYTHONPATH=src python3 scripts/migrate_signaltype_mr_entry.py
# หรือ SQL: scripts/add_signaltype_mr_entry.sql
```

**ตรวจสอบ:** `ensure_mr_entry_signal_enum` ใน `init_db()` (รันอัตโนมัติตอน start)

---

### 4. New Files & Structure

| ไฟล์ | หน้าที่ |
|------|---------|
| `src/ibot/strategies/mr_console_codes.py` | ค่าคงที่ MR_* strings |
| `docs/INDICATORS_AND_SIGNALS.md` | Warm-up, shift(1), MR codes |
| `docs/PAXG_MR_OPTIMIZATION.md` | PAXG MR grid-search results |
| `scripts/migrate_signaltype_mr_entry.py` | Migration script สำหรับ enum |

---

### 5. Agent Contract (สำหรับ AI)

**Grounding Rules:**
1. ใช้ `MR_ELIGIBLE` (ไม่ใช่ `FULL_SIGNAL`) สำหรับ auto-BUY
2. `eligible` + `MR_ELIGIBLE` = auto-BUY condition
3. `MR_BLOCK_WEEKEND` ≠ ปุ่ม Emergency (คนละเรื่อง)
4. อย่าลบ `shift(1)` ออกจาก backtest (parity กับ live)

**Checklist ก่อนจบงาน:**
- [ ] รัน `PYTHONPATH=src pytest -q`
- [ ] ถ้าเปลี่ยน enum/column ต้องเช็ค `init_db()` path
- [ ] ไม่มี secrets ใน code/README/tests

---

## 📊 MR Screener Logic

**เงื่อนไข MR_ELIGIBLE:**
1. RSI < `RSI_OVERSOLD` (default 35-40) → oversold
2. ADX แท่งก่อนหน้า ≤ `ADX_THRESHOLD` (ไม่แรงเกิน)
3. Rebound จาก oversold (RSI เริ่มขึ้น)
4. ไม่ใช่ weekend (ถ้า `SKIP_WEEKEND_SCREENER=true`)

**Flow:**
```
PAXG Price → RSI Oversold? → ADX OK? → Rebound? → MR_ELIGIBLE → Auto-BUY
```

---

## 🎯 สิ่งต้องอัปเดตใน Telegram Reporter

1. ✅ **Signal Codes** — ใช้ `MR_ELIGIBLE`, `MR_BLOCK_WEEKEND`, etc.
2. ✅ **Symbol Focus** — แสดง PAXG เป็นหลัก
3. ✅ **Signal Type** — ตรวจสอบ `signal_type = mr_entry`
4. ✅ **Eligible Indicator** — แยกระหว่าง eligible vs auto_trade_eligible

---

## 📚 References

- `docs/ARCHITECTURE.md` - Runtime flows
- `docs/INDICATORS_AND_SIGNALS.md` - MR console codes §6
- `docs/PAXG_MR_OPTIMIZATION.md` - PAXG-specific optimization
- `src/ibot/strategies/ema_rsi_screener.py` - MR logic
- `src/ibot/strategies/mr_console_codes.py` - Constants
