# Charity - Confidential Charity Platform

## Description

Charity is a blockchain-based charity platform where donation amounts, recipient details, and fund distribution remain encrypted. Donors can contribute to causes without revealing their donation amounts, and charities can receive funds without exposing their financial needs.

## Functionality

- Encrypted donation creation (amount, recipient, purpose)
- Private fund distribution to charities
- Confidential tracking of donation impact
- Encrypted charity profiles and needs
- Private donation history
- Public decryption for verification and transparency reports

## Smart Contracts

- `CharityCore.sol` - Main contract for managing donations and charities
- `DonationManager.sol` - Contract for encrypted donation processing
- `ImpactTracker.sol` - Contract for private impact measurement

## UI/UX

### Donor Dashboard
- Form to create donations with encrypted amount fields
- List of active charities with encrypted needs
- Personal donation history (encrypted amounts)
- Impact reports (encrypted metrics)

### Charity Dashboard
- Encrypted charity profile and needs
- List of received donations (amounts encrypted)
- Impact tracking (encrypted metrics)
- Fund withdrawal interface

### Public Transparency
- Aggregated statistics (decrypted totals)
- Verified impact reports
- Charity verification badges

## Technical Requirements

- **Technology Stack:**
  - Zama FHEVM v0.9
  - Next.js 16 (App Router)
  - React 19
  - TypeScript
  - Tailwind CSS
  - Wagmi v3 (MetaMask only, using `injected()` connector)
  - Ethers.js v6.8.0
  - @zama-fhe/relayer-sdk v0.3.0

- **Network:** Sepolia Testnet
- **Relayer:** https://relayer.testnet.zama.org

## Deployed Contract Addresses

- **CHARITY_CORE**: `0x01404B4a8AcAf8EFC989A0B2735B7db8C3fD790F` ([Sepolia Etherscan](https://sepolia.etherscan.io/address/0x01404B4a8AcAf8EFC989A0B2735B7db8C3fD790F))
- **DONATION_MANAGER**: `0x8e173f1853B19052b999Ba540B5aE9CCa7d6fF9C` ([Sepolia Etherscan](https://sepolia.etherscan.io/address/0x8e173f1853B19052b999Ba540B5aE9CCa7d6fF9C))
- **IMPACT_TRACKER**: `0x65c5224A4a6F29B056E30c15bC80604bfE3C0151` ([Sepolia Etherscan](https://sepolia.etherscan.io/address/0x65c5224A4a6F29B056E30c15bC80604bfE3C0151))

## Environment Variables

```env
NEXT_PUBLIC_CHAIN_ID=11155111
NEXT_PUBLIC_RPC_URL=https://sepolia.gateway.tenderly.co
NEXT_PUBLIC_RELAYER_URL=https://relayer.testnet.zama.org
NEXT_PUBLIC_CHARITY_CORE_ADDRESS=0x01404B4a8AcAf8EFC989A0B2735B7db8C3fD790F
NEXT_PUBLIC_DONATION_MANAGER_ADDRESS=0x8e173f1853B19052b999Ba540B5aE9CCa7d6fF9C
NEXT_PUBLIC_IMPACT_TRACKER_ADDRESS=0x65c5224A4a6F29B056E30c15bC80604bfE3C0151
```

## Deployment

1. Deploy smart contracts to Sepolia
2. Update `contracts.json` with deployed addresses
3. Configure environment variables
4. Deploy frontend to Vercel

## API Functions

**CharityCore:**
- `registerCharity(euint32 encryptedNeeds, string description)` - Register charity
- `createDonation(uint256 charityId, euint32 encryptedAmount)` - Create donation
- `distributeFunds(uint256 donationId)` - Distribute funds to charity

**DonationManager:**
- `processDonation(uint256 donationId)` - Process encrypted donation
- `trackImpact(uint256 charityId, euint32 encryptedMetrics)` - Track impact

**ImpactTracker:**
- `recordImpact(uint256 charityId, euint32 encryptedValue)` - Record impact metrics
- `getAggregatedImpact(uint256 charityId)` - Get aggregated impact (decrypted)

