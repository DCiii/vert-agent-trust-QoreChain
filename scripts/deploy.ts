import { network } from "hardhat";

async function main() {
  // Conectar a la red configurada
  const { ethers } = await network.connect();
  
  console.log("🚀 Desplegando VERT en QoreChain Testnet...");

  // 1. Obtener la cuenta que pagará el gas
  const [deployer] = await ethers.getSigners();
  console.log("Desplegando con la cuenta:", deployer.address);

  // 2. Dirección de tu POI (Usamos una de prueba para el hackathon)
  const mockPOIAddress = "0x0000000000000000000000000000000000000001"; 

  // 3. Obtener el contrato VERT y desplegarlo pasando la dirección del POI
  const VERT = await ethers.getContractFactory("VERT");
  const vert = await VERT.deploy(mockPOIAddress);

  await vert.waitForDeployment();
  const address = await vert.getAddress();

  console.log(`✅ Contrato VERT desplegado exitosamente en: ${address}`);
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});