# TOOLS.md - RT-Lead

## Environment

- OS target: Kali Linux
- OpenClaw Gateway: ต้องพร้อมก่อนเริ่ม training

## Key Commands

```bash
openclaw gateway restart
openclaw channels status --probe
openclaw agents list --bindings
openclaw logs --follow
```

## Session Commands

```bash
# เริ่ม session ใหม่
./scripts/init-session.sh <scenario-id>

# ปิด session และดู metrics
./scripts/close-session.sh <session-id>
```

## Team Routing

- `rt-recon`: reconnaissance
- `rt-webops`: web/API exploitation
- `rt-access`: access/impact validation
- `rt-debrief`: scoring + lessons learned
