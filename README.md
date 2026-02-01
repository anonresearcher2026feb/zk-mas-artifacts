# ZK-Private MAS: Privacy-Preserving Multi-Agent Coordination

Implementation artifacts for **Trustless Agent Swarms** — a framework for privacy-preserving coordination among autonomous AI agents on EVM blockchains.

## Overview

This system integrates four cryptographic primitives:
- **Groth16 ZK proofs** for reputation threshold proofs
- **EIP-5564 stealth addresses** for unlinkable transfers
- **ERC-4337 account abstraction** for gasless execution
- **Semaphore** for anonymous group signaling

## Deployed Contracts (Base Sepolia)

All contracts are verified on [BaseScan](https://sepolia.basescan.org):

| Contract | Address | Verified |
|----------|---------|----------|
| Groth16Verifier | [`0x3DEBf9993941924a34993638006b70bB8776AD0A`](https://sepolia.basescan.org/address/0x3DEBf9993941924a34993638006b70bB8776AD0A) | ✅ |
| SimpleSemaphore | [`0xD68CB849F341046FB42Adb687759DDe9e91CAba5`](https://sepolia.basescan.org/address/0xD68CB849F341046FB42Adb687759DDe9e91CAba5) | ✅ |
| ReputationVerifier | [`0xB7fcE76ce956d8BC7c5CE8b1bb31786F7fa3d3a0`](https://sepolia.basescan.org/address/0xB7fcE76ce956d8BC7c5CE8b1bb31786F7fa3d3a0) | ✅ |
| SimpleAccountV6 | [`0xB685d67Da791E3E5996650827FdfE9C9cf27cCD3`](https://sepolia.basescan.org/address/0xB685d67Da791E3E5996650827FdfE9C9cf27cCD3) | ✅ |
| EntryPoint (v0.6) | [`0x5FF137D4b0FDCD49DcA30c7CF57E578a026d2789`](https://sepolia.basescan.org/address/0x5FF137D4b0FDCD49DcA30c7CF57E578a026d2789) | ✅ |

## Repository Structure

```
├── circuits/
│   └── reputation_proof.circom   # Full ZK circuit (586 constraints)
├── contracts/
│   └── ISimpleAccountV6.sol      # Contract interfaces
└── python/
    └── example_usage.py          # API documentation & usage examples
```

## Circuit Verification

The reputation proof circuit can be independently verified:

```bash
# Install dependencies
npm install -g circom snarkjs

# Compile circuit
circom circuits/reputation_proof.circom --r1cs --wasm --sym

# Check constraints
snarkjs r1cs info reputation_proof.r1cs
# Output: 586 constraints
```

## Benchmarks

| Metric | Value | Notes |
|--------|-------|-------|
| Proof Generation | 580ms ± 4ms | n=50, Node.js/snarkjs |
| On-chain Verification | 407,576 gas | Groth16 O(1) |
| Semaphore Signal | 178,234 gas | Anonymous voting |
| Full Coordination | 801,231 gas | ~$0.20 at 0.1 gwei |
| Circuit Constraints | 586 | Poseidon + GreaterEqThan |

## Security Properties

1. **Identity Privacy**: Stealth addresses prevent transaction linkability
2. **Reputation Privacy**: ZK proofs reveal only threshold predicates
3. **Coordination Privacy**: Semaphore enables anonymous group signaling

## Citation

```bibtex
@article{trustless-agent-swarms-2026,
  title={Trustless Agent Swarms: Zero-Knowledge Proofs for Private Multi-Agent Coordination on EVM},
  year={2026},
  note={Contracts verified on Base Sepolia}
}
```

## License

MIT - Circuit code only. Full implementation available upon publication.
