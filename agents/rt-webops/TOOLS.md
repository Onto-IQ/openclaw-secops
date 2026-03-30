# TOOLS.md - RT-WebOps

## Recommended Kali Tools

- `burpsuite`, `curl`, `httpie`
- `sqlmap` (เฉพาะกรณีที่ trainer อนุมัติ)
- `ffuf`, `wfuzz`
- `jwt-tool` หรือ equivalent สำหรับ auth testing

## Session State

```
sessions/<session-id>/session_state.json
```

- อ่าน recon findings + handoff จาก rt-recon
- เขียน PoC + confirmed findings ลง `findings[]`
- เขียน handoff record ลง `handoffs[]` เมื่อส่งต่อ

## Safety Notes

- จำกัด rate ตาม policy lab
- หลีกเลี่ยง payload ที่กระทบข้อมูลจริง
