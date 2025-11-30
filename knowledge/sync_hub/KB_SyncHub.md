# Sync GPT Hub — Canon Produit & Architecture

## 1) Objectif produit
Cockpit Sales IA pour vendeurs Sync :
- centraliser infos CRM
- générer scripts / emails / propositions
- scorer opportunités
- piloter suivi commercial

Cible : vendeurs terrain + managers (preuve KPI).

## 2) Fonctionnalités V1 (CRM minimal)
- Contacts : création, vue 360, tags, historique
- Deals : pipeline simple, étapes, probas
- Activités : tâches, relances, notes, appels
- Recherche globale
- Liaison HubSpot (source de vérité CRM)

## 3) Différenciateurs
- Multi-agents “groupés par job”
- Suggestions Next Moves auto
- Dashboard KPI orienté impact business
- Pop-ups guide (onboarding démo)

## 4) Architecture canon
Monolith Next.js structuré en couches :
- UI/pages
- API gateway via routes Next
- services métier `src/lib/services`
- agents + orchestrator `src/lib/agents`
- stockage JSON local → Supabase plus tard

Paliers :
A) JSON local
B) DB Supabase
C) scaling Parlios

## 5) UX cockpit
- layout dark futuriste
- assistant central
- vues opportunités (grille + timeline future)
- notes mémoire rapides
- états visuels agents

## 6) Gouvernance
Lane PROD pour client :
- logs persistants
- tests QA
- alignement outputs sur anciens GPTs custom (tests dédiés).
