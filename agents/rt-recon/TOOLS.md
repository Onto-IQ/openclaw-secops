# TOOLS.md - RT-Recon

## Recommended Kali Tools

- `nmap`, `naabu` (ตาม policy lab)
- `httpx`, `whatweb`, `ffuf`
- `nikto` (ถ้า scenario อนุญาต)

## Session State

```
sessions/<session-id>/session_state.json
```

- อ่าน scope + targets ก่อนเริ่มทำงาน
- เขียน findings ลง `findings[]`
- เขียน handoff record ลง `handoffs[]` เมื่อส่งต่อ

## Working Contract

- ส่ง output ที่มี evidence และ reproducible
- เมื่อพบ path ชัดเจน ให้ handoff ไป `rt-webops`
