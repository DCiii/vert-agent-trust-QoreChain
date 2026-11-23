const { ethers } = require("ethers");
const provider = new ethers.JsonRpcProvider("https://evm-testnet.qore.host");
const PRIVATE_KEY = "0x4e1da6350eb5f0d4c313c8e4928360caf5ad3fb7e319059649210c8b6886c87e"; 
const wallet = new ethers.Wallet(PRIVATE_KEY, provider);
const VERT_CONTRACT_ADDRESS = "0x51b15C4aD58c8Ef75B2848e973e864d5bE38c411";
const VERT_ABI = ["function recordDecision(bytes32 decisionHash) external"];

async function main() {
    console.log("🤖 Iniciando Agente Físico Raspberry Pi...");
    const vertContract = new ethers.Contract(VERT_CONTRACT_ADDRESS, VERT_ABI, wallet);
    const decisionText = `Agente Pi: Latido a las ${new Date().toISOString()}`;
    const decisionHash = ethers.keccak256(ethers.toUtf8Bytes(decisionText));
    
    console.log(`📝 Registrando: ${decisionText}`);
    console.log(`🔑 Hash: ${decisionHash}`);

    try {
        const tx = await vertContract.recordDecision(decisionHash);
        console.log(`⏳ Enviada! Hash: ${tx.hash}`);
        await tx.wait();
        console.log("✅ ¡Registrado en QoreChain!");
    } catch (error) {
        console.error("❌ Error:", error);
    }
}
main();