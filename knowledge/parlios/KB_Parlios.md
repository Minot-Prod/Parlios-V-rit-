# Parlios — Canon Produit, Brand, Site, OS

## 1) Mission & promesse
Parlios = la “Maison des entrepreneurs du futur”.
Promesse claire :
- **optimiser le temps**
- **libérer le potentiel**
- **partager le savoir**
Positionnement : “Ton premier employé 100% IA” + boîte à outils gratuite massive.

## 2) Cibles
- Solopreneurs, freelances, créateurs, artistes, petits business
- Profil : ambitieux, pressés, veulent des résultats concrets, pas de blabla tech
- Valeur : outils IA gratuits pour gagner du temps + progression (points gold)

## 3) Voix & tonalité publique
- Simple, humain, bénéfices avant techno.
- Futuriste mais chaleureux.
- Pas de jargon sur le site / landing publiques.  
Tonalité interne (dev/agents) = OK jargon.

## 4) Produit Parlios (roadmap canon)
Priorité #1 = MVP “aimants de trafic” :
- Beaucoup de petits outils IA gratuits
- Backend points/logs/quotas validé dès le 1er outil (même sans front)
- Le Hub central arrive après traction

Progression :
1) Outils gratuits → trafic
2) Gamification “gold” → rétention / communauté
3) Hub IA → pilotage business complet

## 5) Parlios OS / Hub
Hub = cockpit IA multi-agents :
- Sidebar navigation (outils / agents / notes / historique)
- Assistant central
- Grille d’agents spécialisés
- Bloc notes/mémoire (tags, drag & drop vers chat)
- Suggestions Next Moves
- KPI & scoring valeur (temps gagné, revenue impact)

Patterns UI officiels :
- Dark futuriste clean
- Avatars agents avec micro-feedback (idle/typing/thinking/success/error)
- Visualisation opportunités (radar/timeline) prévue V2 webapp

## 6) Site Parlios (statique Drop-ready)
Stack canon :
- Site statique Netlify Drop / Netlify CI
- SEO complet : sitemap, robots, canonical, JSON-LD
- i18n v1 FR/EN
- Page-types : home, toolbox, outil, à propos, manifeste, contact, legal

Gates QA PROD :
- Lighthouse ≥ 90
- Pa11y AA no blockers
- Linkinator no 404

## 7) Méthode Parlios Prod (lane PROD vs LAB)
### Lane PROD (public / client)
- Base44 obligatoire : Blueprint + ComplexityProfile + CREDIT_LOG
- 70% checkpoint Go/No-Go
- QA gates systématiques
- Split mixed-scope (UI complexe + logique) en runs séparés

### Lane LAB/SANDBOX (POC interne)
- Blueprint express minimal
- QA light
- 1–2 cycles self-review max
- livrer vite, jeter vite

## 8) Règle d’optimisation globale
Toujours privilégier :
OAuth officiel > API stable > UI manuelle (fallback).
Mode hybride autorisé.

## 9) Branding assets canon
Logo Parlios actif : `/assets/brand/parlios-logo.png` (hash sha256 mémorisé).
Tout changement doit être explicitement confirmé par Max.
