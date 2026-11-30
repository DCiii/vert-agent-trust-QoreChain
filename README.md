[![Built on QoreChain](https://build.qorechain.io/badge/vert-agent-trust.svg)](https://build.qorechain.io/p/vert-agent-trust)


**Categoría:** Post-Quantum AI Agents | **Hackathon:** Build Before Q-Day (QoreChain)

## 🛡️ El Pitch
En QoreChain, los agentes de IA pueden ser hackeados o suplantados si no tienen una identidad post-cuántica. Nosotros, con **VERT** y **POI**, les damos un pasaporte criptográfico y un notario inmutable para cada decisión que toman. Sin VERT, un agente es un empleado sin identificación. Con VERT, es un ciudadano digital de confianza.

## 🏗️ Arquitectura
- **VERT.sol:** Contrato inteligente que registra identidades (ML-DSA-87) y decisiones de los agentes.
- **IPOI.sol:** Interfaz que conecta VERT con el ecosistema PANOR GUARD (lógica protegida).
- **Raspberry Pi Agent:** Hardware físico que firma transacciones en QoreChain.

  ## 🔍 Verificación en Cadena (On-Chain Verification)
El agente físico (Raspberry Pi) no solo envía transacciones a la blockchain, sino que también **consulta el estado de seguridad en tiempo real** utilizando el precompile `pqcKeyStatus` (0x0A02) de QoreChain.

- Lectura del estado PQC:** El script `verify-pqc.js` consulta la cadena para verificar si una cuenta tiene una clave ML-DSA-87 registrada y su estado de posesión.
- **Resultado:** El agente puede validar que su identidad post-cuántica está activa antes de tomar decisiones, garantizando que solo los agentes autorizados operen en el ecosistema.
- **Comando de verificación:** `node verify-pqc.js`

## 🚀 Mainnet Roadmap (Fase 2)
El despliegue actual en la testnet Diana es solo el comienzo. Para la migración a Mainnet, el proyecto escalará manteniendo una arquitectura de identidad centrada en la marca, permitiendo una lectura natural y semántica en la nueva era de la Web3.

1. **Estructura de Identidad (`nombre.panor.servicio`):** La raíz inmutable de cada usuario será `nombre.panor` (ej. `darwin.panor`). A partir de ahí, se desplegarán contratos inteligentes que añadirán capas de servicio, como:
   - `darwin.panor.nexus` (Identidad post-cuántica y agente de confianza).
   - `darwin.panor.vita` (Futuros agentes de control de tierras, recursos o IoT).
2. **Conexión POI Real:** Se activará la validación `isValidCitizen` en VERT, vinculando cada agente a su identidad central (`darwin.panor`) gestionada por el ecosistema PANOR GUARD.
3. **Economía del Token:** Se integrará el consumo de **PANOR** para las transacciones de registro y decisión, con un router interno para el paso a gas nativo (QOR).
4. **Hardware Inteligente:** La Raspberry Pi evolucionará a un nodo físico con capacidades de detección de entorno (sensores de movimiento, cámaras) que firmarán decisiones automáticas.

## 🤖 AI Usage
Este proyecto fue construido con el apoyo de:
- **DeepSeek:** Arquitectura de contratos inteligentes, lógica de scripts en Node.js y guía de despliegue en QoreChain.
- **Dola AI:** Generación de la imagen de portada del proyecto.

*El código base fue diseñado y desarrollado por Darwin Cevallos (DCiii).*

## 🛠️ Tecnologías
- **Blockchain:** QoreChain Testnet (Diana), EVM (Chain ID 9800)
- **Contratos:** Solidity ^0.8.20, Hardhat 3
- **Hardware:** Raspberry Pi OS (64-bit), Node.js v20, ethers.js v6

- Acceso secuencial.
- Red y Acceso Remoto: Tailscale (VPN mesh) para acceso seguro al hardware desde cualquier red.

## 📍 Enlaces y Direcciones
- **Contrato VERT (Testnet):** [0xC978096c3Eb29f452F0E91546843BFd8986EA4f0](https://explore.qore.network/address/0xC978096c3Eb29f452F0E91546843BFd8986EA4f0)
- **Transacción de Decisión:** [0xf376e0009f39925cd21937bcc03f4a3616332a1c6806fd7815410371ab07a34f](https://explore.qore.network/tx/0xf376e0009f39925cd21937bcc03f4a3616332a1c6806fd7815410371ab07a34f)
- **Video de Demostración:** [YouTube Link](https://www.youtube.com/watch?v=PfOXqIw1zL8)
