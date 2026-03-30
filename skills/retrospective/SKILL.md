# SKILL: retrospective

## Purpose

สรุปผล session แบบ evidence-driven เพื่อปิดงาน training และปรับปรุงรุ่นถัดไป

## Required Inputs

- `scenario_id`
- `evidence_bundle`
- `scoring_rubric`

## Workflow

1. Review evidence จากทุก phase
2. สรุป what worked / what failed
3. Calculate score และ penalty ตาม rubric
4. สร้าง remediation actions ที่ทำได้จริง

## Output Contract

- Timeline summary
- Attack chain summary
- Score breakdown
- Top 3 defensive actions

## Safety Guardrails

- สรุปตาม evidence เท่านั้น
- ใช้ภาษากลางและ actionable
