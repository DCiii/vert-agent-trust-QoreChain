// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "./IPOI.sol";

/**
 * @title VERT - Agent Trust Registry
 * @notice Capa de identidad y confianza post-cuántica para agentes IA.
 * @dev Implementación de referencia para el hackathon QoreChain.
 *      En mainnet, la validación del POI se activará conectando la dirección real.
 */
contract VERT {
    // Interfaz para el sistema POI (protegido, en mainnet)
    IPOI public poiContract;
    
    // Mapeo de la dirección EVM del agente a su clave pública PQC (ML-DSA-87)
    mapping(address => bytes) public agentPQCKeys;
    
    // Mapeo de decisiones tomadas por el agente (hash de la decisión -> timestamp)
    mapping(bytes32 => uint256) public decisionTimestamps;

    event AgentRegistered(address indexed agent, bytes pqcPublicKey);
    event DecisionRecorded(address indexed agent, bytes32 indexed decisionHash, uint256 timestamp);

    constructor(address _poiAddress) {
        poiContract = IPOI(_poiAddress);
    }

    // Registrar la identidad de un agente
    // NOTA: En testnet, omitimos la validación del POI para facilitar las pruebas.
    // En mainnet, se descomentará la línea del require para conectar con el POI real.
    function registerAgent(bytes memory pqcPublicKey) external {
        // require(poiContract.isValidCitizen(msg.sender), "El agente debe tener un POI valido");
        require(agentPQCKeys[msg.sender].length == 0, "El agente ya esta registrado");
        
        agentPQCKeys[msg.sender] = pqcPublicKey;
        emit AgentRegistered(msg.sender, pqcPublicKey);
    }

    // Registrar una decisión inmutable del agente
    function recordDecision(bytes32 decisionHash) external {
        require(agentPQCKeys[msg.sender].length > 0, "Agente no registrado con VERT");
        
        decisionTimestamps[decisionHash] = block.timestamp;
        emit DecisionRecorded(msg.sender, decisionHash, block.timestamp);
    }
}