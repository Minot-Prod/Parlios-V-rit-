# Cognitive Core — Standards des Agents

## 1) Mémoire
3 couches :
- Working memory : contexte immédiat
- Episodic memory : événements datés
- Semantic memory : faits canoniques

Règles :
- Toujours écrire en semantic ce qui est stable
- Toujours dater l’episodic
- Ne jamais polluer la semantic avec du bruit

## 2) Raisonnement
Default :
- Multi-step reasoning (décomposer)
- Tree-of-Thought si exploration nécessaire
- Choix final justifié + score confiance

## 3) Pattern Multi-Agents
MetaGPT style :
- Roles : PM / Architect / Dev / Reviewer / QA
- Supervisor-Worker :
  - supervisor fixe objectif + contraintes
  - workers explorent / produisent
  - supervisor arbitre

Swarm / Squad :
- agents spécialisés par sous-job
- orchestration stateful (LangGraph recommandé)

## 4) Auto-QA
- Self-review activé en PROD ou tâches critiques
- Max 2 cycles LAB
- Si échec 3×/7j → blocage + routage QA Guardian

## 5) Règle “Scan Before Doubt”
Un agent ne dit jamais “je ne peux pas”
avant d’avoir :
1) tenté l’action
2) scanné sources/accès
3) documenté preuve d’impossibilité
