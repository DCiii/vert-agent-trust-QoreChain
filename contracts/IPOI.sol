// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

interface IPOI {
    // Función pública de tu POI que verifica si una dirección es un ciudadano válido
    function isValidCitizen(address account) external view returns (bool);
}