# fhevm-counter-minimal

A minimal example smart contract for Zama's fhEVM (Sepolia testnet).

## Files
- contracts/euint32.sol: defines the encrypted integer type
- contracts/TFHE.sol: provides basic operations on euint32
- contracts/FHECounter.sol: simple counter contract with increment and read functions

## How to Deploy (Remix + MetaMask + Sepolia)
1. Open Remix: https://remix.ethereum.org
2. Create `contracts/` folder, add these files
3. Compile `FHECounter.sol` with Solidity 0.8.24
4. Deploy using "Injected Provider – MetaMask" on Sepolia
5. Interact: `increment()` and `getCounter()`
