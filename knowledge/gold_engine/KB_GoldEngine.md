# Gold Engine — Prompts, Discovery, Extraction

## 1) Gold Prompt (structure canon)
Bloc obligatoire :
- Role (hyper précis)
- Context (données + contraintes)
- Goal (résultat attendu)
- Scope (in/out)
- Acceptance (tests de réussite)
- Output format (JSON/MD strict)
- QA rules (self-review, vérifications)

## 2) Libraries canoniques
Deux familles :
1) Business / stratégie / growth / ops
2) Agents / tools / archi / workflows

Chaque prompt doit :
- être autonome
- avoir un input/output clair
- être versionné

## 3) Continuous Gold Discovery v2.1 (logique)
Pipeline :
1) Scan sources (web, docs internes, transcripts)
2) Détection ressources “gold”
3) Scoring (business impact, novelty, reuse)
4) Structuration (Gold Prompt + tags)
5) Stockage KB + index auto
6) Re-scan périodique → update canon

## 4) Gold Resource Extraction Continuous v2
Extraction:
- patterns réutilisables
- checklists actionnables
- flows n8n / scripts / templates
- prompts prêts à déployer

## 5) Gouvernance
- Un gold = doit survivre sans contexte externe
- Doublons : garder version la + récente / la + complète
