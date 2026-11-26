[![Built on QoreChain](https://build.qorechain.io/badge/vert-agent-trust.svg)](https://build.qorechain.io/p/vert-agent-trust)

# VERT-Agent-Trust

**Categoría:** Post-Quantum AI Agents
**Hackathon:** Build Before Q-Day (QoreChain)

## El Pitch
En QoreChain, los agentes de IA pueden ser hackeados o suplantados si no tienen una identidad post-cuántica. Nosotros, con VERT y POI, les damos un pasaporte criptográfico y un notario inmutable para cada decisión que toman. Sin VERT, un agente es un empleado sin identificación. Con VERT, es un ciudadano digital de confianza.

## Arquitectura
- **VERT.sol**: Contrato inteligente que registra identidades (ML-DSA-87) y decisiones de los agentes.
- **IPOI.sol**: Interfaz que conecta VERT con el ecosistema PANOR GUARD (lógica protegida).
- **Raspberry Pi Agent**: Hardware físico que firma transacciones en QoreChain.
