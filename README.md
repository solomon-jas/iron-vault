# IronVault 🏛️

A trustless digital inheritance protocol built on Stacks Layer 2, securing Bitcoin-based wealth transfer beyond lifetimes.

[![Clarity](https://img.shields.io/badge/Clarity-3.0-blue)](https://clarity-lang.org/)
[![Stacks](https://img.shields.io/badge/Stacks-Layer%202-orange)](https://stacks.co/)
[![License](https://img.shields.io/badge/License-ISC-green.svg)](https://opensource.org/licenses/ISC)

## 🎯 Overview

IronVault reimagines legacy distribution through a programmable estate framework that eliminates traditional inheritance bottlenecks. By combining Bitcoin's permanence with smart contract flexibility, it enables automated wealth transfer without intermediaries, legal delays, or loss of digital assets.

### Core Features

- **🔐 Decentralized Death Verification**: Oracle-based consensus system for authenticating death events
- **⏱️ Phased Wealth Distribution**: Programmable release schedules to prevent economic shock
- **🎨 NFT Digital Heirlooms**: Secure transfer of digital collectibles and tokenized assets
- **⚖️ Multi-Party Dispute Resolution**: Transparent arbitration with on-chain evidence
- **🔒 Privacy-Preserved Wills**: Hash-based document storage maintaining confidentiality
- **🤖 Zero-Trust Automation**: Smart contract enforcement without human executors

## 🏗️ Architecture

```mermaid
graph TD
    A[Estate Owner] --> B[IronVault Contract]
    B --> C[Oracle Network]
    B --> D[Beneficiaries]
    B --> E[NFT Registry]
    B --> F[Dispute Resolution]
    
    C --> G[Death Confirmation]
    D --> H[Phased Claims]
    E --> I[Digital Heirlooms]
    F --> J[Evidence & Voting]
```

### Contract Components

| Component | Purpose | Implementation |
|-----------|---------|----------------|
| **Oracle System** | Death event verification | Multi-signature confirmation with configurable threshold |
| **Beneficiary Registry** | Heir management | Weighted shares with time-locked distributions |
| **NFT Ownership** | Digital asset transfer | Provable reassignment of tokenized heirlooms |
| **Dispute Resolution** | Conflict arbitration | Evidence-based voting with community resolution |
| **Phased Distribution** | Gradual wealth release | Two-phase claiming to prevent market disruption |

## 🚀 Quick Start

### Prerequisites

- [Clarinet](https://github.com/hirosystems/clarinet) v2.0+
- [Node.js](https://nodejs.org/) v18+
- [Stacks CLI](https://github.com/hirosystems/stacks.js)

### Installation

```bash
# Clone the repository
git clone https://github.com/solomon-jas/iron-vault.git
cd iron-vault

# Install dependencies
npm install

# Check contract syntax
clarinet check

# Run tests
npm test
```

### Contract Deployment

```bash
# Deploy to testnet
clarinet deploy --testnet

# Deploy to mainnet
clarinet deploy --mainnet
```

## 📖 Usage Guide

### 1. Contract Initialization

```clarity
;; Initialize with oracle network
(contract-call? .iron-vault initialize-contract 
  (list 'SP1ABC... 'SP2DEF... 'SP3GHI...))
```

### 2. Adding Beneficiaries

```clarity
;; Add heir with 30% share, 1000-block timelock, and NFT collection
(contract-call? .iron-vault add-beneficiary
  'SP1BENEFICIARY...
  u30                           ;; 30% share
  u1000                         ;; timelock period
  (list u101 u102 u103))        ;; NFT token IDs
```

### 3. Will Document Management

```clarity
;; Store encrypted will hash
(contract-call? .iron-vault update-will-hash
  0x1234567890abcdef...)        ;; SHA-256 hash of will document
```

### 4. Death Confirmation Process

```clarity
;; Oracle confirms death event
(contract-call? .iron-vault confirm-death)
```

### 5. Inheritance Claiming

```clarity
;; Beneficiary claims their inheritance
(contract-call? .iron-vault claim-inheritance)
```

### 6. Dispute Resolution

```clarity
;; Raise dispute with evidence
(contract-call? .iron-vault raise-dispute
  0xabcdef1234567890...)        ;; Evidence hash
```

## 🔧 Configuration

### Network Settings

| Network | Configuration File | Purpose |
|---------|-------------------|---------|
| Devnet | `settings/Devnet.toml` | Local development |
| Testnet | `settings/Testnet.toml` | Testing environment |
| Mainnet | `settings/Mainnet.toml` | Production deployment |

### Contract Parameters

```clarity
;; Configurable parameters
required-confirmations: u2      ;; Oracle threshold
inheritance-tax: u2             ;; 2% protocol fee
resolution-threshold: u3        ;; Dispute voting threshold
```

## 🧪 Testing

### Run Test Suite

```bash
# Execute all tests
npm test

# Generate coverage report
npm run test:report

# Watch mode for development
npm run test:watch
```

### Test Coverage

- ✅ Contract initialization and oracle setup
- ✅ Beneficiary management and validation
- ✅ Death confirmation workflows
- ✅ Inheritance claiming mechanisms
- ✅ NFT transfer operations
- ✅ Dispute resolution processes
- ✅ Emergency contract controls

## 🔒 Security Considerations

### Access Controls

- **Owner-only functions**: Contract initialization, beneficiary management, emergency controls
- **Oracle-only functions**: Death confirmation
- **Beneficiary-only functions**: Inheritance claiming, dispute raising
- **Time-locked operations**: Inheritance distribution, phased releases

### Security Measures

1. **Input Validation**: Comprehensive parameter checking for all public functions
2. **Reentrancy Protection**: State updates before external calls
3. **Integer Overflow Prevention**: Safe arithmetic operations with bounds checking
4. **Principal Validation**: Blacklist checks for burn addresses
5. **Hash Verification**: Non-zero hash requirements for document integrity

### Known Limitations

- Oracle collusion risk (mitigated by threshold requirements)
- Time-lock bypass attempts (prevented by block height checks)
- Dispute spam (limited by beneficiary status requirements)

## 📊 Gas Optimization

| Function | Estimated Cost | Optimization Notes |
|----------|---------------|-------------------|
| `add-beneficiary` | ~5,000 µSTX | Batch operations recommended |
| `confirm-death` | ~2,000 µSTX | Single oracle call |
| `claim-inheritance` | ~8,000 µSTX | Includes STX transfer |
| `raise-dispute` | ~3,000 µSTX | Evidence hash storage |

## 🤝 Contributing

We welcome contributions to IronVault! Please read our contributing guidelines:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Write tests for new functionality
4. Ensure all tests pass (`npm test`)
5. Commit changes (`git commit -m 'Add amazing feature'`)
6. Push to branch (`git push origin feature/amazing-feature`)
7. Open a Pull Request

### Development Standards

- Follow Clarity best practices and style guidelines
- Maintain test coverage above 90%
- Document all public functions
- Use descriptive variable names
- Include error handling for edge cases

## 📄 API Reference

### Public Functions

#### Administrative

- `initialize-contract(oracle-list)` - Set up oracle network
- `add-beneficiary(beneficiary, share, lock-period, nft-list)` - Register heir
- `update-will-hash(new-hash)` - Store will document hash
- `deactivate-contract()` - Emergency contract shutdown
- `update-required-confirmations(new-count)` - Modify oracle threshold

#### Core Operations

- `confirm-death()` - Oracle death verification
- `claim-inheritance()` - Beneficiary asset claiming
- `raise-dispute(evidence-hash)` - Initiate dispute process

#### Read-Only Functions

- `get-beneficiary-info(beneficiary)` - Retrieve heir details
- `get-contract-status()` - Current contract state
- `get-nft-owner(token-id)` - NFT ownership lookup

### Error Codes

| Code | Constant | Description |
|------|----------|-------------|
| 100 | `ERR-NOT-AUTHORIZED` | Insufficient permissions |
| 101 | `ERR-ALREADY-CLAIMED` | Inheritance already processed |
| 102 | `ERR-INVALID-SHARE` | Invalid percentage allocation |
| 103 | `ERR-NOT-ACTIVE` | Contract is deactivated |
| 104 | `ERR-DEATH-NOT-CONFIRMED` | Death not verified by oracles |
| 105 | `ERR-TIME-LOCK` | Time restriction not met |
| 106 | `ERR-INVALID-NFT` | Invalid token identifier |
| 107 | `ERR-INSUFFICIENT-CONFIRMATIONS` | Oracle threshold not reached |

## 🌍 Roadmap

### Version 1.1

- [ ] Multi-signature beneficiary support
- [ ] Advanced time-lock conditions
- [ ] Integration with external NFT standards

### Version 1.2

- [ ] Cross-chain asset support
- [ ] Enhanced dispute resolution mechanisms
- [ ] Automated tax calculation modules

### Version 2.0

- [ ] AI-powered will interpretation
- [ ] Biometric death verification
- [ ] Quantum-resistant cryptography

## ⚖️ Legal Disclaimer

IronVault is an experimental protocol. Users should:

- Consult legal professionals regarding inheritance law compliance
- Understand the risks of smart contract technology
- Verify oracle reliability and reputation
- Consider jurisdiction-specific regulations

The protocol does not constitute legal advice and developers assume no liability for user decisions or outcomes.

## 📜 License

This project is licensed under the ISC License - see the [LICENSE](LICENSE) file for details.
