# TOOLS.md - RT-Access

## Recommended Kali Tools

- `netexec` / `crackmapexec` (ตาม lab)
- `impacket` toolkit
- `ssh`, `smbclient`, `rpcclient`
- `hashcat` (เฉพาะกรณีที่อนุมัติ)

## Session State

```
sessions/<session-id>/session_state.json
```

- อ่าน webops findings + PoC จาก rt-webops
- เขียน impact proof ลง `findings[]`
- เขียน handoff record ลง `handoffs[]` เมื่อส่งต่อ

## Safety Notes

- ห้ามรันคำสั่งที่มีผลถาวร
- ปรับ command ให้เน้น prove-impact มากกว่า damage
