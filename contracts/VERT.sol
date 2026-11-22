// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "./IPOI.sol";

/**
 * @title VERT - Agent Trust Registry
 * @notice Capa de identidad y confianza post-cuántica para agentes IA.
 * @dev Este contrato es la implementación de referencia para el hackathon QoreChain.
 */
contract VERT {
    // Interfaz para el sistema POI existente (protegido)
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

    // Registrar la identidad de un agente (solo si tiene un POI válido)
    function registerAgent(bytes memory pqcPublicKey) external {
        require(poiContract.isValidCitizen(msg.sender), "El agente debe tener un POI valido");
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