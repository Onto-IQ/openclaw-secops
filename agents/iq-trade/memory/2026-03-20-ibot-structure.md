# 2026-03-20 - iBot โครงสร้างใหม่ (Rebuilt)

## สรุป
iBot ถูกสร้างใหม่เป็นระบบแบบ Enterprise มีฐานข้อมูล PostgreSQL และ FastAPI Web Console

---

## 🏗️ โครงสร้างระบบใหม่

### 1. Database Layer (PostgreSQL + SQLAlchemy Async)
**ไฟล์:** `src/ibot/database/`

| Model | หน้าที่ |
|-------|---------|
| `Trade` | บันทึกการเทรด (entry/exit, PnL, SL/TP) |
| `BotLog` | ล็อกทุกเหตุการณ์ (level, category, stack trace) |
| `SystemStatus` | สถานะระบบ real-time (balance, positions, uptime) |
| `MarketData` | ข้อมูลตลาด + อินดิเคเตอร์ (EMA, RSI, ADX) |
| `Configuration` | Key-Value store สำหรับการตั้งค่า |

**Enums:**
- `TradeStatus`: pending, open, closed, cancelled
- `TradeSide`: buy, sell  
- `SignalType`: full, soft, watch, none
- `LogLevel`: debug, info, warning, error, critical

---

### 2. Web Layer (FastAPI)
**ไฟล์:** `main.py` (single entrypoint)

| Endpoint | หน้าที่ |
|----------|---------|
| `GET /` | Web Console (static HTML) |
| `GET /docs` | OpenAPI Swagger UI |
| `POST /api/bot/start` | เริ่มบอท |
| `POST /api/bot/stop` | หยุดบอท |
| `GET /api/logs` | ดูล็อกล่าสุด |
| `GET /api/status` | สถานะระบบ |
| `GET /api/signals` | สัญญาณล่าสุด |

**รองรับ:**
- `APPLICATION_ROOT=/ibot` สำหรับ reverse proxy
- Tailscale Serve integration
- CORS enabled

---

### 3. Bot Core (Async)
**ไฟล์:** `src/ibot/bot/core.py`

- Async event loop
- Scan scheduler
- Auto-write `data.json` หลังแต่ละ scan
- Start/Stop controls ผ่าน API

---

### 4. Backtest Module
**ไฟล์:** `src/ibot/backtest/`

| ไฟล์ | หน้าที่ |
|------|---------|
| `vectorbt_engine.py` | VectorBT integration (optional) |
| `signals.py` | Signal generation logic |
| `optimization.py` | Grid search + holdout validation |
| `optimize.py` | CLI entrypoint |
| `history.py` | ดึงประวัติจาก Binance |

**Features:**
- Train/Holdout split (70/30 default)
- Grid search parameters
- SL/TP simulation
- Fees & slippage (0.1% + 0.05%)
- สถิติ: Sharpe, Sortino, Calmar, Profit Factor, SQN

**CLI:** `ibot-optimize --symbol BTCUSDT --interval 1h`

---

### 5. Strategies
**ไฟล์:** `src/ibot/strategies/`

| ไฟล์ | หน้าที่ |
|------|---------|
| `ema_rsi_screener.py` | EMA Cross + RSI < 30 + ADX > 25 |
| `ta_indicators.py` | Technical indicators (EMA, RSI, ADX) |
| `base.py` | Base strategy class |

**Strategy:** Long Only, EMA 9/21 Cross, RSI < 30, ADX > 25

---

### 6. Position Management
**ไฟล์:** `src/ibot/`

| ไฟล์ | หน้าที่ |
|------|---------|
| `position_manager.py` | SL/TP management, auto-exit |
| `position_sizing.py` | Kelly Criterion + Risk-based sizing |
| `trade_logger.py` | CSV/JSON logging |

---

### 7. Learning System
**ไฟล์:** `src/ibot/`

| ไฟล์ | หน้าที่ |
|------|---------|
| `error_logger.py` | Auto log + pattern detection (3x = alert) |
| `self_reflection.py` | Daily/weekly review |
| `analytics.py` | Expectancy, Kelly, Performance metrics |

---

### 8. Exchange Integration
**ไฟล์:** `src/ibot/exchange/binance_client.py`

- Binance API (Spot/Margin)
- Async client
- Testnet support

---

## 📁 โครงสร้างไดเรกทอรี

```
ibot/
├── main.py                 # FastAPI entrypoint
├── init_db.py              # Initialize PostgreSQL tables
├── pyproject.toml          # Dependencies
├── .env                    # API keys, DB URL
├── .env.example            # Template
├── README.md               # Full documentation
├── DEVELOPMENT_PLAN.md     # Original plan
├── ibot_manager.sh         # Start/stop/restart/status
├── restart.sh              # Quick restart
├── start_fastapi.sh        # Foreground run
├── install_systemd.sh      # Systemd service install
├── systemd/                # Service files
│
├── web_console/            # Static HTML dashboard
│   ├── index.html          # Main console
│   └── data.json           # Live data (auto-updated)
│
├── src/ibot/
│   ├── __main__.py         # CLI entry
│   ├── cli.py              # Command handlers
│   ├── config.py           # Settings loader
│   ├── indicators.py       # Custom indicators
│   ├── analytics.py        # Performance metrics
│   ├── trade_logger.py     # Trade logging
│   ├── position_manager.py # SL/TP management
│   ├── position_sizing.py  # Kelly sizing
│   ├── error_logger.py     # Error tracking
│   ├── self_reflection.py  # Learning system
│   │
│   ├── bot/
│   │   └── core.py         # Async bot engine
│   │
│   ├── web/
│   │   ├── __init__.py
│   │   ├── console_routes.py   # API routes
│   │   └── snapshot.py         # Data snapshot
│   │
│   ├── database/
│   │   ├── __init__.py
│   │   ├── connection.py       # SQLAlchemy engine
│   │   ├── models.py           # All ORM models
│   │   └── crud.py             # Database operations
│   │
│   ├── strategies/
│   │   ├── __init__.py
│   │   ├── base.py
│   │   ├── ema_rsi_screener.py
│   │   └── ta_indicators.py
│   │
│   ├── backtest/
│   │   ├── __init__.py
│   │   ├── vectorbt_engine.py
│   │   ├── signals.py
│   │   ├── optimization.py
│   │   ├── optimize.py
│   │   └── history.py
│   │
│   ├── exchange/
│   │   ├── __init__.py
│   │   └── binance_client.py
│   │
│   └── learning/
│       └── __init__.py
│
├── scripts/
│   ├── daily_report.py
│   ├── reset_ibot_db.py
│   ├── drop_ibot_db.py
│   └── create_postgres_database.py
│
├── tests/
│   ├── test_auto_execute.py
│   ├── test_config.py
│   ├── test_indicators.py
│   ├── test_ta_indicators.py
│   └── test_backtest_signals.py
│
├── logs/
│   ├── bot/
│   ├── trades/
│   ├── errors/
│   └── reports/
│
└── docs/
    ├── ARCHITECTURE.md
    ├── TAILSCALE_IBOT.md
    └── ...
```

---

## ⚙️ การติดตั้งและรัน

### 1. Install
```bash
cd ibot
python3 -m venv .venv
source .venv/bin/activate
pip install -e ".[dev,web,backtest]"
cp .env.example .env
# Edit .env: BINANCE_API_KEY, BINANCE_SECRET_KEY, DATABASE_URL
```

### 2. Initialize Database
```bash
PYTHONPATH=src python3 init_db.py
```

### 3. Run Server
```bash
./restart.sh
# or
./ibot_manager.sh start
```

Access: http://localhost:8080/

### 4. Tailscale Serve (optional)
```bash
tailscale serve --bg 8080
# Access: https://your-machine.ts.net/
```

---

## 🎯 CLI Commands

```bash
# One-time ping
ibot --once

# Scan EMA/RSI/ADX
ibot --scan

# Optimize parameters
ibot-optimize --symbol BTCUSDT --interval 1h

# Daily report
python scripts/daily_report.py
```

---

## 📊 Key Improvements จากเวอร์ชันเก่า

| ของเก่า | ของใหม่ |
|---------|---------|
| Static HTML only | FastAPI + PostgreSQL |
| File-based logs | Database logging (queryable) |
| No persistence | Full CRUD for trades |
| Manual backtest | VectorBT + optimization |
| Sync code | Async throughout |
| Simple screener | Full strategy framework |
| No API | REST API + OpenAPI |

---

## ✅ Status
- **Database:** ✅ PostgreSQL schema พร้อม
- **Web Console:** ✅ FastAPI + static HTML
- **Bot Core:** ✅ Async loop พร้อม
- **Backtest:** ✅ VectorBT + optimization
- **Strategy:** ✅ EMA+RSI+ADX พร้อม
- **Position Mgmt:** ✅ SL/TP + Kelly sizing

**พร้อมใช้งาน!** แค่ตั้งค่า `.env` แล้วรัน `main.py`
