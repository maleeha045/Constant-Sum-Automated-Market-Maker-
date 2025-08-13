# 🚀 CSAMM (Constant Sum Automated Market Maker) Contract



![Ethereum](https://img.shields.io/badge/Network-Holesky_Testnet-blue?style=flat-square&logo=ethereum)
![Foundry](https://img.shields.io/badge/Deployed_With-Foundry-orange?style=flat-square)
![Etherscan Verified](https://img.shields.io/badge/Contract_Verified-Yes-green?style=flat-square)




## 📜 Description

The **CSAMM** smart contract implements a **Constant Sum Automated Market Maker (AMM)** for decentralized exchanges (DEXs) on the **Ethereum blockchain**. Unlike the traditional **Constant Product AMM** (such as Uniswap), the **Constant Sum AMM** maintains a **constant sum** between the reserves of two tokens, rather than a constant product. This allows for **direct 1:1 token swaps** without slippage, ideal for scenarios where prices are always predictable and there's no fee structure for trades.

In this contract, users can:
- **Swap** tokens from one to another.
- **Add liquidity** to the pool and receive Liquidity Provider (LP) shares.
- **Remove liquidity** from the pool and redeem tokens in proportion to their LP shares.

This AMM model is well-suited for applications that require **exact price swaps** (such as stablecoins) and liquidity pools where prices do not deviate much from the market value.

### **Key Features:**

- 🔄 **Token Swaps**: Users can swap `token0` for `token1` or vice versa with no slippage, as the constant sum model keeps the price linear.
- 💧 **Add Liquidity**: Liquidity providers can add equal value amounts of `token0` and `token1` to the pool and receive LP shares in return.
- 🏦 **Remove Liquidity**: Liquidity providers can withdraw their liquidity from the pool by burning LP shares and receiving `token0` and `token1`.
- ⚖️ **No Slippage**: Unlike constant product AMMs, this contract does not incur slippage during swaps, providing a 1:1 ratio for token exchanges.
- 🛠️ **ERC20 Compliant**: Fully compliant with ERC20 token standards, supporting deposits, withdrawals, and transfers within the pool







---

## 📡 Deployment Details
- **Network:** Ethereum (Holesky Testnet)
- **Chain ID:** `17000` <!-- Add Chain ID if applicable -->
- **Token0 Contract Address:** [`0x794733305AAe6E1737Bfa3fEA80C3E1c3E648EaF`](https://holesky.etherscan.io/address/0x794733305AAe6E1737Bfa3fEA80C3E1c3E648EaF#code) <!-- Add your deployed contract address -->
-  **Token1 Contract Address:** [`0xe9D079B5766DC5d78485d77063f4477886ca9032`](https://holesky.etherscan.io/address/0xe9D079B5766DC5d78485d77063f4477886ca9032#code) <!-- Add your deployed contract address -->
-  **CSAMM Contract Address:** [`0x72d22bFCfBF3998a642Ee8b1D6A87c20e4723aCe`](https://holesky.etherscan.io/address/0x72d22bfcfbf3998a642ee8b1d6a87c20e4723ace#code) <!-- Add your deployed contract address -->
- **Etherscan Verification:** ✅ Verified
- **Explorer Link:** [View on Etherscan](https://holesky.etherscan.io/address/0x72d22bfcfbf3998a642ee8b1d6a87c20e4723ace#code) <!-- Add link to verified contract on Etherscan -->

---

## 🛠 Installation & Setup  
Follow these steps to interact with the contract using Foundry:  

 **Clone the repository**
```sh

https://github.com/moeenali01/CSAMM-Constant-Sum-Automated-Market-Maker-Contract.git
cd CSAMM-Constant-Sum-Automated-Market-Maker-Contract.git
```
 **Install dependencies**
```sh

forge install
```
 **Compile the contract**
```sh
forge build
```
 **Deploy (example command, adjust accordingly)**
 ```sh
forge script script/deploy.s.sol --rpc-url $HOLESKY_RPC --private-key $PRIVATE_KEY --broadcast
```
**Interact with smart contract**
```sh
cast call <CONTRACT_ADDRESS> "functionName(arguments)"
```

  ## **Foundry**

**Foundry is a blazing fast, portable and modular toolkit for Ethereum application development written in Rust.**

Foundry consists of:

-   **Forge**: Ethereum testing framework (like Truffle, Hardhat and DappTools).
-   **Cast**: Swiss army knife for interacting with EVM smart contracts, sending transactions and getting chain data.
-   **Anvil**: Local Ethereum node, akin to Ganache, Hardhat Network.
-   **Chisel**: Fast, utilitarian, and verbose solidity REPL.


