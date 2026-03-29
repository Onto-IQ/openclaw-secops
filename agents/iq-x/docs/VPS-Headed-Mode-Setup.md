# VPS Headed Mode Setup Guide

## เป้าหมาย
รัน agent-browser แบบ Headed Mode บน VPS (ที่ไม่มีหน้าจอจริง)

## สิ่งที่ต้องติดตั้ง

### 1. Xvfb (X Virtual Framebuffer)
```bash
sudo apt-get update
sudo apt-get install -y xvfb
```

### 2. หรือใช้ Docker (แนะนำ)
```bash
# รัน container ที่มี display พร้อมใช้
docker run -d --name xvfb -e DISPLAY=:99 -p 5999:5999 jlesage/xvfb
```

## วิธีใช้ Script ใหม่

### Option A: ใช้ Script ที่เตรียมไว้
```bash
chmod +x ~/scripts/x-research-headed.sh
~/scripts/x-research-headed.sh
```

### Option B: รันด้วย Xvfb โดยตรง
```bash
# Start virtual display
Xvfb :99 -screen 0 1920x1080x24 -ac &
export DISPLAY=:99

# Run agent-browser with headed mode
agent-browser --headed open https://x.com
```

## ข้อดีของ Headed Mode บน VPS

1. **Organic Behavior** - X เห็นว่าเป็น browser จริง
2. **Longer Session** - Cookie ทนขึ้น
3. **Less Detection** - ไม่ถูกจับว่าเป็น bot ง่ายๆ
4. **Can Take Screenshots** - ดูได้ว่า AI ทำอะไรอยู่

## ข้อควรระวัง

1. **Resource** - Headed mode ใช้ RAM/CPU มากกว่า
2. **Xvfb Required** - ต้องมี virtual display
3. **Stability** - ถ้า Xvfb crash ต้อง restart

## แนะนำ: Hybrid Approach

เนื่องจากเราเป็น VPS ที่มี resource จำกัด แนะนำ:

1. **ตอน Scout** → ใช้ Headed Mode (เพื่อ cookie ทน)
2. **ตอน Monitor** → ใช้ Headless Mode (ประหยัด resource)
3. **ถ้า Cookie หมด** → Alert ให้ manual login แล้ว save state ใหม่

## ทดสอบ

```bash
# Test virtual display
Xvfb :99 -screen 0 1920x1080x24 -ac &
export DISPLAY=:99

# Test browser
agent-browser --headed open https://x.com

# If works, cookie should last longer
```

---

*Note: ต้องมี sudo access เพื่อติดตั้ง Xvfb*
