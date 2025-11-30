# Orchestration Multi-Agents — Canon

## 1) LangGraph (default)
- Graph d’état
- reprise sur erreur
- mémoire stateful
- routage outils/agents

Use-cases :
- Parlios OS
- Sync Hub
- pipelines Gold

## 2) Alternatives LAB
- AutoGen : prototypes rapides multi-agents
- CrewAI : squads métier simples
- Swarm : fan-out / fan-in léger

## 3) Pattern routing
- Handshake → Routing → Arbitration → Reporting
- Toujours logguer décisions d’arbitrage
- Rester aligné Base44 en PROD
