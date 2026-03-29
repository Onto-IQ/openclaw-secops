# Skill Audit Template (v2)

## Audit Checklist

### 1. GitHub Metrics
- [ ] Stars ⭐ (≥10 แนะนำ)
- [ ] Forks 🍴
- [ ] License (ต้องมี!)
- [ ] Last commit date
- [ ] Owner/Author verification

### 2. Skill Quality
- [ ] Version number
- [ ] Clear description
- [ ] Trigger patterns ชัดเจน
- [ ] Examples มี

### 3. Security
- [ ] Hardcoded secrets/keys
- [ ] External API calls
- [ ] Scripts ที่ run ได้
- [ ] **MCP Server inspection** ← NEW

### 4. MCP Server Inspection (NEW)
- [ ] Source package ชัดเจน (npm, pypi, etc.)
- [ ] Official/Verified publisher หรือไม่
- [ ] Open source code ตรวจสอบได้หรือไม่
- [ ] Endpoint ตรงกับ docs หรือไม่
- [ ] Network calls ปกติหรือไม่

### 5. Red Flags
- [ ] License = NULL
- [ ] Stars < 5
- [ ] No source code
- [ ] Blackbox MCP tools

---

## Scoring

| Category | Pass | Fail |
|----------|------|------|
| GitHub Metrics | Stars ≥5, License มี | NULL license, Stars <5 |
| Security | No secrets, Clean scripts | Hardcoded keys |
| MCP Inspection | Source verified, Open | Blackbox |

---

Created: 2026-03-17
Updated: 2026-03-17 (v2 - added MCP inspection)
