# Base44 / Ops Canon

## ComplexityProfile
Champs :
- scope_size (XS-XL)
- novelty
- data_volume
- integration_count
- ui_depth
- risk_level
- deadline_pressure

Score = base20 + coeffs (cap 100)  
Budget = 5 + 0.7*Score (min 10, cap 40)

## CREDIT_LOG
Obligatoire en PROD.
Checkpoint 70% → Go/No-Go.

## QA Gates PROD
- Lighthouse ≥ 90
- Pa11y AA OK
- Linkinator 404 = 0
- Tests agents alignement outputs

Lane LAB = gates light.

## DevOps
- secrets check (UA_N8N_BASE_URL etc.)
- playbook HTTPS Netlify
- CI/CD IA (ci_loop)
