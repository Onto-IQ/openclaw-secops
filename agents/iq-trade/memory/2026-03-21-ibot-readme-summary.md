# iBot README Summary - Understanding the System

**Date:** 2026-03-21  
**Source:** `/root/.openclaw/workspace/finance/ibot/README.md`

---

## 🎯 What is iBot?

iBot is a **Binance trading bot** with **FastAPI web console** — ระบบเทรดคริปโตอัตโนมัติที่มีหน้าเว็บควบคุม

**Core Stack:**
- Python 3.11+
- FastAPI + Uvicorn (Web server)
- PostgreSQL (Database สำหรับเก็บ state)
- Binance API (เทรด)

---

## 📁 โครงสร้างโปรเจกต์ (Project Layout)

```
ibot/
├── main.py                 # Uvicorn entrypoint (HTTP server)
├── init_db.py              # สร้างตาราง PostgreSQL
├── pyproject.toml          # Dependencies
├── .env                    # API keys (ห้าม commit)
├── web_console/            # หน้าเว็บ (HTML static files)
│
├── src/ibot/
│   ├── bot/core.py         # สมองหลัก — async scan loop
│   ├── execution/auto_sizing.py  # คำนวณขนาดออเดอร์ (Kelly)
│   ├── web/                # FastAPI routes
│   ├── database/           # PostgreSQL models + CRUD
│   ├── strategies/ema_rsi_screener.py  # กฎการเข้า
│   └── backtest/           # VectorBT + optimization
│
├── scripts/                # Helper scripts
├── tests/                  # pytest
└── docs/ARCHITECTURE.md    # เอกสารละเอียด
```

---

## ⚙️ วิธีติดตั้ง (Install)

```bash
cd ibot
python3 -m venv .venv
source .venv/bin/activate
pip install -e ".[dev,web,backtest]"
cp .env.example .env
# แก้ไข .env: ใส่ BINANCE_API_KEY, DATABASE_URL
```

**สร้าง Database:**
```bash
PYTHONPATH=src python3 init_db.py
```

---

## 🚀 วิธีรัน (Run)

### 1. Start Server (Background)
```bash
./ibot_manager.sh start     # หรือ ./restart.sh
```

**URLs:**
- Console: http://localhost:8080/
- API Docs: http://localhost:8080/docs

### 2. CLI (ไม่ต้องรัน server)
```bash
# Ping Binance
ibot --once

# สแกนหาสัญญาณ
PYTHONPATH=src python -m ibot --scan
```

### 3. Stop/Restart/Status
```bash
./ibot_manager.sh stop      # หยุด
./ibot_manager.sh restart   # รีสตาร์ท
./ibot_manager.sh status    # เช็คสถานะ
./ibot_manager.sh logs      # ดูล็อก
```

---

## 🔌 API Endpoints (สำคัญ)

| Method | Path | ทำอะไร |
|--------|------|--------|
| GET | `/api/status` | สถานะระบบ (balance, positions) |
| GET | `/api/signals` | สัญญาณล่าสุด |
| GET | `/api/trades` | ประวัติการเทรด |
| GET | `/api/positions` | เปิด position อยู่ |
| POST | `/api/bot/start` | เริ่ม scan loop |
| POST | `/api/bot/stop` | หยุด scan loop |
| GET | `/api/config` | อ่าน config |
| POST | `/api/config` | ตั้ง config (auto_execute) |
| POST | `/api/emergency` | Kill switch (ฉุกเฉิน) |
| POST | `/api/order` | ส่งคำสั่งซื้อ/ขาย manual |

**Legacy:** `POST /bot/start`, `POST /bot/stop` (redirect ไป console)

---

## 🤖 Auto Execute (เทรดอัตโนมัติ)

**เปิด:** ที่ console หรือ `POST /api/config` ด้วย `{"auto_execute": true}`

**พฤติกรรม:**
- บอทจะ **BUY อัตโนมัติ** เมื่อสัญญาณผ่าน
- คำนวณ **ขนาดออเดอร์** ตาม:
  1. **Half-Kelly** (ถ้ามีข้อมูลเทรดพอ + expectancy > 0)
  2. **Risk % คงที่** (ถ้ายังไม่ถึงเกณฑ์)

**SL/TP อัตโนมัติ:**
- ถ้า `AUTO_PLACE_EXIT_OCO=true` → วาง **OCO order** (TP + SL) บน Binance
- ถ้า OCO ไม่ได้ → fallback เป็น **market SELL**

**Env ที่เกี่ยวข้อง:**
- `AUTO_EXECUTE` — เปิด/ปิด auto
- `AUTO_ORDER_MIN_USDT` — ขั้นต่ำต่อออเดอร์
- `AUTO_ORDER_MAX_USDT` — ขีดสูงสุด (optional)
- `MAX_POSITION_PCT` — % ของพอร์ตต่อ position
- `RISK_PER_TRADE_PCT` — % ความเสี่ยงต่อเทรด
- `KELLY_MIN_TRADES` — จำนวนเทรดขั้นต่ำก่อนใช้ Kelly
- `STOP_LOSS_PCT` — % stop loss (default -3%)
- `TAKE_PROFIT_PCT` — % take profit (default +5%)
- `AUTO_PLACE_EXIT_OCO` — วาง OCO อัตโนมัติ (default true)

---

## 📊 Backtest (Investic Series)

### Install
```bash
pip install -e ".[backtest]"
```

### รัน Backtest
```bash
export PYTHONPATH=src

# Backtest เดียว
ibot-backtest --symbol BTCUSDT --interval 1h

# แยก train/test (70/30)
ibot-backtest --symbol BTCUSDT --train-ratio 0.7

# บันทึกกราฟ
ibot-backtest --symbol BTCUSDT --plot reports/btc.png
```

### Optimize (Grid Search)
```bash
# ค้นหาพารามิเตอร์ดีที่สุด
ibot-optimize --symbol BTCUSDT --interval 1h --train-ratio 0.7

# กำหนด grid เอง
ibot-optimize --symbol ETHUSDT --param-grid '{"ema_fast":[7,9],"ema_slow":[21,26]}'
```

**หลักการ:**
- Grid search บน **train set**
- รันชุดที่ชนะบน **out-of-sample** โดยไม่ปรับซ้ำ
- ลด **curve fitting** (overfitting)

---

## 🌐 Tailscale Access

### วิธีที่ 1: HTTP ตรง (ไม่มี S)
```
http://100.x.x.x:8080/          # Tailscale IP
http://srv1368386.tail14b7d8.ts.net:8080/   # MagicDNS
```

### วิธีที่ 2: HTTPS ผ่าน Tailscale Serve
```bash
tailscale serve --bg 8080
# เข้า: https://srv1368386.tail14b7d8.ts.net/
```

**แนะนำ:** ตั้ง `HOST=127.0.0.1` ใน `.env` เมื่อใช้ Serve (เพื่อความปลอดภัย)

### Serve หลาย path
```bash
# / → OpenClaw (port 18789)
# /ibot → iBot (port 8080)
tailscale serve --bg http://127.0.0.1:18789
tailscale serve --bg --set-path /ibot http://127.0.0.1:8080
```

---

## ⚠️ สิ่งสำคัญที่ต้องรู้

1. **อย่า commit API keys** — ใช้ `.env` เท่านั้น
2. **Kill Switch** — ไม่เทรดวันเสาร์-อาทิตย์ + ADX < 25
3. **Shift(1)** — ใช้แท่งก่อนหน้า ป้องกัน look-ahead bias
4. **Database** — ทุกอย่างบันทึกใน PostgreSQL (trades, logs, status)
5. **APPLICATION_ROOT** — ถ้าตั้ง `/ibot` จะ mount ที่ path นั้น

---

## 🔧 Key Files

| ไฟล์ | ทำอะไร |
|------|--------|
| `src/ibot/bot/core.py` | สมองหลัก — scan loop, auto BUY, SL/TP |
| `src/ibot/web/console_routes.py` | REST API routes |
| `src/ibot/database/crud.py` | Database operations |
| `src/ibot/strategies/ema_rsi_screener.py` | กฎเข้า (EMA+RSI+ADX) |
| `src/ibot/execution/auto_sizing.py` | คำนวณขนาดออเดอร์ |
| `.env.example` | ตัวอย่างตัวแปรทั้งหมด |

---

## 📚 อ่านเพิ่ม

- `docs/ARCHITECTURE.md` — สถาปัตยกรรมละเอียด
- `DEVELOPMENT_PLAN.md` — แผนพัฒนา
- `Investic_Python_Algo_Trading_Full.md` — เอกสาร Investic

---

**Next Steps:**
1. ตรวจสอบ `.env` ให้ครบ
2. รัน `init_db.py` สร้างตาราง
3. ทดสอบ `ibot --scan` ก่อน
4. เปิด server ด้วย `./ibot_manager.sh start`
5. เข้า console ที่ http://localhost:8080/
