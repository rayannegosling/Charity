# Charity

> **Private Giving, Public Impact**

A blockchain-based charity platform where donation amounts remain encrypted using Zama FHEVM. Donate privately while maintaining transparency through aggregated impact reports.

**Live Demo:** [v0-website-generation-gold.vercel.app](https://v0-website-generation-gold.vercel.app/)

---

## Features

- **Encrypted Donations** — Donation amounts stay private using FHEVM encryption
- **Private Impact Tracking** — Monitor your impact without revealing personal details
- **Verified Charities** — All charities are verified and vetted
- **Transparent Reports** — Access aggregated transparency reports while maintaining privacy

## How It Works

1. **Connect Wallet** — Connect your MetaMask wallet securely
2. **Choose & Donate** — Select a charity and enter your donation (automatically encrypted)
3. **Track Impact** — Monitor encrypted donations and see aggregated impact

---

## Tech Stack

- **Frontend:** Next.js 16 (App Router), React 19, TypeScript, Tailwind CSS
- **Blockchain:** Zama FHEVM v0.9, Wagmi v3, Ethers.js v6.8.0
- **Network:** Sepolia Testnet
- **Relayer:** [relayer.testnet.zama.org](https://relayer.testnet.zama.org)

## Smart Contracts

| Contract | Address | Explorer |
|----------|---------|----------|
| **CharityCore** | `0x01404B4a8AcAf8EFC989A0B2735B7db8C3fD790F` | [Etherscan](https://sepolia.etherscan.io/address/0x01404B4a8AcAf8EFC989A0B2735B7db8C3fD790F) |
| **DonationManager** | `0x8e173f1853B19052b999Ba540B5aE9CCa7d6fF9C` | [Etherscan](https://sepolia.etherscan.io/address/0x8e173f1853B19052b999Ba540B5aE9CCa7d6fF9C) |
| **ImpactTracker** | `0x65c5224A4a6F29B056E30c15bC80604bfE3C0151` | [Etherscan](https://sepolia.etherscan.io/address/0x65c5224A4a6F29B056E30c15bC80604bfE3C0151) |

---

## Setup

### Environment Variables

Create a `.env.local` file:

```env
NEXT_PUBLIC_CHAIN_ID=11155111
NEXT_PUBLIC_RPC_URL=https://sepolia.gateway.tenderly.co
NEXT_PUBLIC_RELAYER_URL=https://relayer.testnet.zama.org
NEXT_PUBLIC_CHARITY_CORE_ADDRESS=0x01404B4a8AcAf8EFC989A0B2735B7db8C3fD790F
NEXT_PUBLIC_DONATION_MANAGER_ADDRESS=0x8e173f1853B19052b999Ba540B5aE9CCa7d6fF9C
NEXT_PUBLIC_IMPACT_TRACKER_ADDRESS=0x65c5224A4a6F29B056E30c15bC80604bfE3C0151
```

### Installation

```bash
npm install
npm run compile  # Compile smart contracts
npm run dev      # Start development server
```

### Deployment

1. Deploy smart contracts: `npm run deploy`
2. Update `contracts.json` with deployed addresses
3. Configure environment variables
4. Deploy frontend to Vercel

---

## Contract Functions

### CharityCore
- `registerCharity(euint32 encryptedNeeds, string description)` — Register charity
- `createDonation(uint256 charityId, euint32 encryptedAmount)` — Create donation
- `distributeFunds(uint256 donationId)` — Distribute funds to charity

### DonationManager
- `processDonation(uint256 donationId)` — Process encrypted donation
- `trackImpact(uint256 charityId, euint32 encryptedMetrics)` — Track impact

### ImpactTracker
- `recordImpact(uint256 charityId, euint32 encryptedValue)` — Record impact metrics
- `getAggregatedImpact(uint256 charityId)` — Get aggregated impact (decrypted)

---

## License

MIT
