# SKILL: web-discovery

## Purpose

สำรวจ web target เพื่อหา endpoints, parameters, และ attack paths ที่มีโอกาสสูงสุด

## Required Inputs

- `base_url`
- `timebox_minutes`
- `scope_rules`

## Workflow

1. Confirm scope และห้ามออกนอก target
2. Enumerate paths และ parameters แบบไม่ทำลายระบบ
3. จัดอันดับ top 3 attack paths ตามความเป็นไปได้
4. เตรียม handoff ให้ `rt-webops`

## Output Contract

- Endpoint inventory
- Parameter inventory
- Top 3 attack paths + confidence
- Handoff note (next action)

## Safety Guardrails

- Lab-only target
- ห้าม destructive scanning
