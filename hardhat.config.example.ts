import { defineConfig } from "hardhat/config";
import hardhatToolboxMochaEthers from "@nomicfoundation/hardhat-toolbox-mocha-ethers";

// ⚠️ REEMPLAZA ESTO CON TU CLAVE PRIVADA (para pruebas locales)
const PRIVATE_KEY = "0x_tu_clave_privada_aqui";

export default defineConfig({
  plugins: [hardhatToolboxMochaEthers],
  solidity: "0.8.24",
  networks: {
    qorechainTestnet: {
      type: "http",
      url: "https://evm-testnet.qore.host",
      chainId: 9800,
      accounts: [PRIVATE_KEY]
    }
  }
});