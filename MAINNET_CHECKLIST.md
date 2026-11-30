# 🚀 Checklist de Migración a Mainnet: VERT-Agent-Trust

Este documento detalla los hitos técnicos y de seguridad que deben completarse antes de desplegar la infraestructura de VERT y el ecosistema PANOR GUARD en la red principal (Mainnet) de QoreChain.

## Fase 1: Integración del Contrato POI (El Núcleo)
- [ ] **Despliegue de `POI.sol` en Mainnet:** Desplegar la lógica real de identidad de PANOR GUARD en QoreChain.
- [ ] **Registro de Identidades Humanas:** Asegurar que el sistema puede registrar identidades raíz (ej. `darwin.panor`) con sus claves post-cuánticas.
- [ ] **Activación de `isValidCitizen` en VERT:** Descomentar la validación en `VERT.sol` para que solo los agentes vinculados a un POI válido puedan registrarse y enviar decisiones.

## Fase 2: Despliegue de VERT en Mainnet
- [ ] **Auditoría de Contratos:** Revisar `VERT.sol` e `IPOI.sol` en busca de vulnerabilidades (reentrancy, overflow, manejo de permisos).
- [ ] **Registro de la Raspberry Pi (Agente Físico):** Registrar el hardware con su clave pública post-cuántica (ML-DSA-87) real en la Mainnet.
- [ ] **Configuración de la Ventana EVM:** Asegurar que el mecanismo de autorización EVM de QoreChain esté configurado para transacciones de producción.

## Fase 3: La Economía del Ecosistema (PANOR y QOR)
- [ ] **Desarrollo del Router de Tokens:** Crear un contrato inteligente que reciba **PANOR** de los agentes y lo utilice para pagar el gas (QOR) de las transacciones en la red.
- [ ] **Definición de Tarifas:** Establecer el costo en PANOR para el registro de agentes y el envío de decisiones (ej. latidos o alertas).
- [ ] **Tesorería de PANOR GUARD:** Configurar la dirección que recibirá los tokens PANOR generados por el uso de VERT.

## Fase 4: Hardware y Seguridad de Producción
- [ ] **Seguridad de la Clave Privada:** Migrar la clave privada de la Raspberry Pi a un entorno seguro (Variables de entorno cifradas, HSM o Secure Element).
- [ ] **Sensores Reales:** Integrar la Raspberry Pi con sensores físicos para que el script `agent.js` envíe datos reales en lugar de latidos simulados.
- [ ] **Sistema de Alertas:** Implementar un sistema de notificación que se active cuando VERT registre una decisión crítica en la blockchain.

## Fase 5: Escalabilidad y Multi-Agente
- [ ] **Despliegue del Protocolo NEXUS:** Implementar la lógica de sub-capas de identidad (`nombre.panor.nexus`, `nombre.panor.vita`) para permitir que un mismo humano controle múltiples agentes (seguridad, tierras, finanzas).
- [ ] **Interfaz de Usuario (Dashboard):** Crear un panel web para que los dueños de casas (los `nombre.panor`) puedan ver el historial de decisiones de sus agentes y gestionar sus identidades.

---
*Este documento es una hoja de ruta viva y se actualizará a medida que el ecosistema PANOR GUARD evolucione.*
