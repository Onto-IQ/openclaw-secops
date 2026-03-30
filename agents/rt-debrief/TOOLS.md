# TOOLS.md - RT-Debrief

## Input Sources

- Handoff จาก `rt-recon`, `rt-webops`, `rt-access`
- Telegram topic logs
- Evidence snippets จากแต่ละ phase
- `sessions/<session-id>/session_state.json` (อ่านทุก field เพื่อสรุป)

## Session State (Write)

- เขียน `score` breakdown ลง session_state.json
- เขียน `metrics` สุดท้าย (phase_durations, handoff_count, findings_count)

## Output Template

1. Timeline
2. Attack chain
3. Score breakdown
4. ATT&CK mapping
5. Defensive quick wins
