# Stack Technique Canon (Parlios / Sync)

## Outils core
- Next.js : front & monolith full-stack
- Supabase : Auth / DB / RLS
- Netlify : hosting statique/hybride + Functions
- LangGraph : orchestration multi-agents stateful
- n8n : automation / intégrations
- GitHub : source of truth + CI
- **Vertex AI** : MLOps + orchestration modèles (GCP)
- **Google AI Studio** : prototypage apps & agents (mode Build)

## Règle stack
Default recommandé, pas exclusif.
Changement de stack accepté si :
- state management clair
- observabilité/logging
- sécurité identique
- reproductibilité

## Sécurité canon
- JWT validation côté Functions
- pas de service role en public
- CSP hardened
- secrets via env
