# Finance runtime logs

| โฟลเดอร์ | เนื้อหา |
|-----------|---------|
| **`bot/`** | ผล `ibot --scan` แยกตามวัน — `bot_YYYYMMDD.log` |
| **`reports/`** | รายงานสรุป — `report_YYYYMMDD.txt`, **`daily_latest.txt`** (สรุปล่าสุดจากสคริปต์) |
| **`alerts/`** | การแจ้งเตือน — `alerts.log` |

สคริปต์: `run_bot.sh` เขียนลง `bot/` · `run_report.sh` / `daily_report.py` อ่าน `bot/` เขียน `reports/`
