# ================================
# Setup Parlios Vérité – Structure KB
# C:\Dev\Parlios Vérité
# ================================

$root = 'C:\Dev\Parlios Vérité'

# 1) Créer le dossier racine
if (-not (Test-Path $root)) {
    New-Item -ItemType Directory -Path $root | Out-Null
}

# 2) Sous-dossiers de la base de connaissances
$folders = @(
    'knowledge',
    'knowledge\parlios',          # Brand, manifeste, site, OS
    'knowledge\sync_hub',         # Sync GPT Hub / Sales Cockpit
    'knowledge\cognitive_core',   # Mémoire, reasoning, MAS, MetaGPT, ToT
    'knowledge\gold_engine',      # Prompts gold, discovery, extraction
    'knowledge\stack',            # Stack technique & outils (Next, Supabase, Vertex AI, Google AI Studio, etc.)
    'knowledge\orchestration',    # LangGraph, AutoGen, CrewAI, patterns MAS
    'knowledge\ux',               # UX, UI patterns, site builder, dashboards
    'knowledge\ops',              # Base44, CI/CD, Netlify, n8n, workflows
    'knowledge\pipelines',        # Media, moderation, gamification, data pipelines
    'knowledge\index',            # knowledge_index.json, builds_index, etc.
    'knowledge\archive',          # SUPSERSEDED, vieux bundles non canoniques

    'scripts',                    # Scripts PowerShell d’import / maintenance
    'docs'                        # README globaux, docs meta si besoin
)

foreach ($folder in $folders) {
    $fullPath = Join-Path $root $folder
    if (-not (Test-Path $fullPath)) {
        New-Item -ItemType Directory -Path $fullPath | Out-Null
    }
}

# 3) README globaux (placeholders) – tu pourras les éditer ensuite

# README global de la KB
$kbReadmePath = Join-Path $root 'docs\README_KB.md'
if (-not (Test-Path $kbReadmePath)) {
    $kbReadmeContent = @'
# Parlios Vérité — Base de Connaissances

Ce dossier contient la base de connaissances **canonique** pour Parlios, Sync GPT Hub
et tous les systèmes d’agents associés.

Arborescence principale :

- `knowledge\parlios`        : Brand, manifeste, site, Parlios OS.
- `knowledge\sync_hub`       : Sync GPT Hub, cockpit sales, CRM minimal.
- `knowledge\cognitive_core` : Mémoire, reasoning, gouvernance multi-agents.
- `knowledge\gold_engine`    : Prompts gold, discovery & extraction continues.
- `knowledge\stack`          : Stack technique & outils (Next.js, Supabase, Vertex AI, Google AI Studio, Netlify, LangGraph, n8n, etc.).
- `knowledge\orchestration`  : LangGraph, AutoGen, CrewAI, patterns multi-agents.
- `knowledge\ux`             : UX/UI patterns, site builder, dashboards interactifs.
- `knowledge\ops`            : Base44, CI/CD, Netlify, n8n, workflows ops.
- `knowledge\pipelines`      : Pipelines médias, modération, gamification, data.
- `knowledge\index`          : Index JSON, tables de matières machine-readable.
- `knowledge\archive`        : Contenus superseded / historiques non canoniques.

Ce repo est la **vérité** : les PDF/DOCX/exports chat ne sont plus nécessaires
pour utiliser les agents en production.
'@
    Set-Content -Path $kbReadmePath -Value $kbReadmeContent -Encoding UTF8
}

# README stack – avec Vertex AI & Google AI Studio dans les outils "core"
$stackReadmePath = Join-Path $root 'knowledge\stack\README.md'
if (-not (Test-Path $stackReadmePath)) {
    $stackReadmeContent = @'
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
'@
    Set-Content -Path $stackReadmePath -Value $stackReadmeContent -Encoding UTF8
}

# README gold_engine
$goldReadmePath = Join-Path $root 'knowledge\gold_engine\README.md'
if (-not (Test-Path $goldReadmePath)) {
    $goldReadmeContent = @'
# Gold Engine — Prompts & Ressources Stratégiques

Ce module contient :

- Les **structures de prompts gold** (rôle, contexte, objectifs, contraintes, JSON, self-QA).
- Les **libraries de prompts** (business, agents, outils).
- Les **pipelines de discovery/extraction continue** pour trouver, scorer et stocker les meilleurs patterns.

C\'est ici que les agents viennent chercher :
- des prompts prêts à l’emploi,
- des patterns multi-agents,
- des workflows Gold Discovery & Extraction.
'@
    Set-Content -Path $goldReadmePath -Value $goldReadmeContent -Encoding UTF8
}

# README cognitive_core
$cognitiveReadmePath = Join-Path $root 'knowledge\cognitive_core\README.md'
if (-not (Test-Path $cognitiveReadmePath)) {
    $cognitiveReadmeContent = @'
# Cognitive Core — Mémoire & Raisonnement

Ce module définit le **standard cognitif** des agents :

- Architecture de mémoire (working / episodic / semantic).
- Multi-step reasoning, Tree-of-Thought.
- MetaGPT-style roles, supervisor/worker, squads d\'agents.
- Intégration avec LangGraph pour les flows multi-agents.

Tous les agents sérieux (Parlios OS, Sync GPT Hub, etc.)
s\'alignent sur ces principes.
'@
    Set-Content -Path $cognitiveReadmePath -Value $cognitiveReadmeContent -Encoding UTF8
}

# README parlios
$parliosReadmePath = Join-Path $root 'knowledge\parlios\README.md'
if (-not (Test-Path $parliosReadmePath)) {
    $parliosReadmeContent = @'
# Parlios — Brand, Produit & OS

Ce dossier regroupe :

- Le **manifeste Parlios** (version TED / officielle).
- Le **brand core** (pour qui, pourquoi, promesse, ton).
- La **spec du site** (Drop-ready, Netlify, SEO).
- Les specs **Parlios OS** (cockpit IA, boîte à outils, gamification).

C\'est la référence unique pour tout ce qui touche à Parlios.
'@
    Set-Content -Path $parliosReadmePath -Value $parliosReadmeContent -Encoding UTF8
}

# README sync_hub
$syncReadmePath = Join-Path $root 'knowledge\sync_hub\README.md'
if (-not (Test-Path $syncReadmePath)) {
    $syncReadmeContent = @'
# Sync GPT Hub — Sales AI Cockpit

Ce dossier contient :

- L\'architecture tech du Sync GPT Hub.
- Le design du cockpit Sales AI (dashboard, scoring, KPIs).
- Le CRM minimal (features indispensables).
- Les différenciateurs clés vs autres solutions.

Base officielle pour tous les développements liés à Sync.
'@
    Set-Content -Path $syncReadmePath -Value $syncReadmeContent -Encoding UTF8
}

# README index
$indexReadmePath = Join-Path $root 'knowledge\index\README.md'
if (-not (Test-Path $indexReadmePath)) {
    $indexReadmeContent = @'
# Index & Navigation

Ce dossier doit contenir :

- `knowledge_index.json` : index machine-readable de la KB.
- `builds_index.md`     : index des builds / bundles / versions.
- Tout autre fichier de navigation (cartes, tables des matières).

Les agents et outils (UA, Parlios OS, etc.) utilisent ces fichiers
pour savoir quoi charger en contexte.
'@
    Set-Content -Path $indexReadmePath -Value $indexReadmeContent -Encoding UTF8
}

# (Optionnel) Init Git – décommenter si tu veux initialiser un repo ici
# Set-Location $root
# if (-not (Test-Path (Join-Path $root '.git'))) {
#     git init
#     git add .
#     git commit -m 'Init Parlios Vérité KB structure'
# }

Write-Host "Structure 'Parlios Vérité' créée dans $root" -ForegroundColor Green
