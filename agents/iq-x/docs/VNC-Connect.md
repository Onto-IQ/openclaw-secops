# VNC Server - Quick Connect Guide

## ✅ Status: RUNNING

### Connection Details
| Setting | Value |
|---------|-------|
| **Server** | `100.115.186.108:5901` |
| **Password** | `xaffiliate123` |
| **Hostname** | `srv1368386:5901` |

---

## 🔌 วิธี Connect

### macOS
1. เปิด **Screen Sharing** app (หรือ Finder → Go → Connect to Server)
2. ใส่: `vnc://100.115.186.108:5901`
3. กรอก password: `xaffiliate123`

### Windows
1. ดาวน์โหลด **RealVNC Viewer** หรือ **TigerVNC Viewer**
2. ใส่ Server: `100.115.186.108:5901`
3. กรอก password: `xaffiliate123`

### Linux
```bash
vncviewer 100.115.186.108:5901
# หรือ
remmina -c vnc://100.115.186.108:5901
```

---

## 🌐 หลัง Connect เข้าไปแล้ว

จะเห็น **Openbox desktop** (สีดำ) เปิด terminal แล้วรัน:

```bash
# Open browser for X login
agent-browser --headed open https://x.com/login
```

หรือใช้คำสั่งนี้ที่เตรียมไว้แล้ว:
```bash
~/scripts/vnc-start-browser.sh
```

---

## 📝 ขั้นตอน Login X ผ่าน VNC

1. Connect VNC เข้าไป
2. เห็น desktop สีดำ → คลิกขวา → Terminal
3. รัน: `agent-browser --headed open https://x.com/login`
4. เห็น browser เปิด → กรอก username/password/2FA
5. Login เสร็จ → รัน: `agent-browser --headed state save x-auth.json`
6. ปิด VNC ได้ → Cookie ถูก save แล้ว

---

## 🔄 Start/Stop VNC Server

```bash
# Start
vncserver :1 -geometry 1920x1080 -depth 24

# Stop
vncserver -kill :1

# Check status
ps aux | grep vnc
```

---

*Setup completed: 2026-03-18*
