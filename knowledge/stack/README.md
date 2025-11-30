# Stack & Outils Principaux (Parlios / Sync)

Ce module décrit la **stack technique standard** et les outils
beaucoup utilisés dans l’écosystème Parlios / Sync.

## Outils / services cœur

- **Next.js** : front-end / full-stack app (Parlios OS, Sync GPT Hub).
- **Supabase** : Auth + base Postgres managée + RLS.
- **Netlify** : hébergement statique / hybride, déploiements rapides.
- **LangGraph** : orchestration multi-agents stateful (graph d’état).
- **n8n** : automatisations, intégrations externes, jobs récurrents.
- **Vertex AI (Google Cloud)** : orchestration de modèles, MLOps, déploiement IA.
- **Google AI Studio** : génération d’applications (mode Build), prototypage rapide d’UI & d’agents.
- **GitHub** : versioning, CI/CD, scripts d’import (UA-KNOWLEDGE).

## Règle d’usage

- Cette stack est le **default recommandé**.
- D’autres stacks sont possibles si elles respectent
  les mêmes principes : sécurité, observabilité, reproductibilité.

Les fichiers de ce dossier détaillent les quickstarts, architectures
et bonnes pratiques pour chaque outil.
