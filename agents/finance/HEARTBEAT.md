# HEARTBEAT.md - iBot Trading System (Updated 2026-03-20)

## ตรวจสอบ (เมื่อ heartbeat trigger)

### 1. System Health Check
- Check if `ibot` modules are functioning
- Verify `error_logger.py` has no unhandled patterns  
- Review `self_reflection.py` weekly summary

### 2. Bot Logs
```bash
cat /root/.openclaw/workspace/finance/logs/bot/bot_$(date +%Y%m%d).log
```
หา errors หรือ signals

### 3. Trade Logs (New - Phase 2)
```bash
cat /root/.openclaw/workspace/finance/ibot/logs/trades/trades.csv | tail -10
```
ตรวจสอบการเทรดล่าสุด

### 4. Error Patterns (New - Learning System)
```bash
ls /root/.openclaw/workspace/finance/ibot/logs/errors/ | wc -l
```
ถ้ามี error ซ้ำ 3+ ครั้ง → Alert user

### 5. Market Scan (ถ้าพี่เอกถาม)
```bash
cd /root/.openclaw/workspace/finance/ibot && PYTHONPATH=src python -m ibot --scan
```

## Alert Rules (Updated with Phase 1-3)

| Condition | Level | Action |
|-----------|-------|--------|
| RSI < 30 + EMA Uptrend + ADX > 25 | 🔥 **FULL SIGNAL** | Alert immediately |
| RSI < 30 + Weak ADX | ⚠️ **SOFT SIGNAL** | Alert for manual check |
| RSI < 40 | 👀 **WATCH** | Log only |
| Error 3x in 7 days | 🚨 **PATTERN** | Alert + suggest fix |
| Weekend trading | 🚫 **KILL SWITCH** | Block + notify |

## System Status Check

### Phase 1 Features (Active)
- ✅ .shift(1) - Look-ahead bias prevention
- ✅ ADX > 25 filter - Strong trend only
- ✅ Kill Switch - Weekend + weak trend blocking

### Phase 2 Features (Active)
- ✅ Auto SL (-3%) / TP (+5%)
- ✅ Trade logging (CSV/JSON)
- ✅ Position tracking

### Phase 3 Features (Active)
- ✅ Expectancy calculation
- ✅ Kelly Criterion sizing
- ✅ Performance metrics

## When to stay quiet (HEARTBEAT_OK)
- Late night (23:00-08:00 Bangkok)
- No signals
- Bot running normally
- Market sideways (ADX < 25) - Kill Switch active
- Weekend (Kill Switch active)
