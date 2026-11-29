# Arquitectura Técnica de VERT-Agent-Trust

Este documento detalla la arquitectura del sistema VERT y su integración con el ecosistema PANOR GUARD, diseñado para la era post-cuántica.

## 1. Capa de Identidad: El Núcleo PANOR
En lugar de depender de direcciones de billetera anónimas (0x...), el sistema utiliza identidades semánticas centradas en la marca.

- **Raíz:** `nombre.panor` (Ej. `darwin.panor`). Esta es la identidad inmutable del ciudadano digital.
- **Servicios (Capas):** Los agentes se vinculan como sub-capas del núcleo.
  - `nombre.panor.nexus`: Representa el agente de IA de seguridad doméstica.
  - `nombre.panor.vita`: Representa futuros agentes de gestión de recursos o tierras.

## 2. Capa de Contratos Inteligentes (QoreChain)

### VERT.sol
- **Función:** Actúa como la notaría inmutable.
- **Registro:** Almacena la clave pública post-cuántica (ML-DSA-87) del agente.
- **Decisiones:** Recibe hashes de eventos (latidos, detecciones, alertas) y los guarda con un timestamp inmutable.
- **Seguridad:** En Mainnet, solo los agentes cuyo `nombre.panor` esté validado en el POI podrán registrarse en VERT.

### IPOI.sol
- **Función:** Es el puente entre VERT y el sistema de identidad PANOR GUARD (código propietario).
- **Integración:** Permite que VERT consulte si un agente tiene permiso para operar en nombre de un humano específico.

## 3. Capa Física: El Agente Hardware (Raspberry Pi)
- **Entorno:** Raspberry Pi OS (64-bit), Node.js v20, ethers.js v6.
- **Función:** Ejecuta el script `agent.js`. Captura eventos locales (o simula latidos) y los envía a la blockchain de QoreChain a través de la EVM.
- **Seguridad:** Utiliza la Ventana de Autorización EVM de QoreChain, asegurando que cada transacción esté respaldada por una firma híbrida (clásica + post-cuántica).

## 4. Flujo de Trabajo (Workflow)
1. **Registro:** El agente (`nexus.darwin.panor`) firma una transacción para registrarse en `VERT.sol`.
2. **Verificación:** `VERT.sol` consulta a `IPOI.sol` si `darwin.panor` es válido.
3. **Acción:** El agente detecta un evento (ej. movimiento) y envía el hash de la decisión a `VERT.sol`.
4. **Auditoría:** Cualquier persona puede verificar en el explorador de QoreChain que la decisión fue tomada por el agente correcto y firmada con su clave post-cuántica.
