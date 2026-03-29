# VNC ไม่เห็น? ใช้วิธีนี้แทน

## วิธีที่ง่ายกว่า: รันผ่าน SSH โดยตรง

### Step 1: SSH เข้า VPS (ผ่าน Tailscale)
```bash
tailscale ssh root@srv1368386
# หรือ
ssh root@100.115.186.108
```

### Step 2: รัน browser แบบ headed
```bash
export DISPLAY=:1
cd /root/.openclaw/workspace/x-affiliate

# เปิด browser
agent-browser --headed open https://x.com/login
```

### Step 3: ดู screenshot ว่าเป็นยังไง
```bash
# ในอีก terminal หนึ่ง
export DISPLAY=:1
agent-browser --headed screenshot /tmp/x-status.png

# ดูว่าไฟล์มีขนาดเท่าไหร่
ls -la /tmp/x-status.png
```

### Step 4: ถ้า login เสร็จแล้ว บันทึก state
```bash
export DISPLAY=:1
agent-browser --headed state save x-auth.json
```

---

## หรือใช้ VNC แบบง่าย (no window manager)

แทนที่จะใช้ Openbox ให้รัน browser อย่างเดียวเลย:

```bash
# Kill VNC เก่า
vncserver -kill :1

# สร้าง xstartup ใหม่ (รัน browser ตรงๆ)
echo '#!/bin/bash
export DISPLAY=:1
cd /root/.openclaw/workspace/x-affiliate
agent-browser --headed open https://x.com/login
wait' > ~/.vnc/xstartup
chmod +x ~/.vnc/xstartup

# Start VNC
vncserver :1 -geometry 1920x1080 -depth 24
```

แล้ว connect VNC จะเห็น browser เต็มจอเลย

---

## สรุป

ถ้า VNC ไม่เห็นอะไร → ใช้ SSH + screenshot แทน ง่ายกว่า
หรือแก้ xstartup ให้รัน browser อย่างเดียว
