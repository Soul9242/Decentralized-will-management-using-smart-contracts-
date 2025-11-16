# WillLocker

A decentralized will management system that securely stores encrypted wills on IPFS and manages access through time-locked smart contracts on Ethereum.

## Features

- 🔒 **Client-side encryption** - Wills are encrypted locally using AES-GCM before upload
- 📦 **IPFS storage** - Encrypted files stored on IPFS via web3.storage
- ⏰ **Time-locked release** - Beneficiaries can claim wills after a specified unlock time
- 💓 **Heartbeat monitoring** - Backend service tracks owner activity for inactivity detection
- 🔄 **Operator/Relayer** - Optional forced release mechanism for inactive owners (WillLockerV2)
- 🎨 **Modern UI** - React frontend with wallet integration

## Architecture

### Smart Contracts

- **WillRegistry.sol** - Factory contract for creating WillLocker instances
- **WillLocker.sol** - Core contract storing encrypted will CID, unlock time, and beneficiary
- **WillLockerV2.sol** - Extended version with operator pattern for forced release

### Frontend

- React + Vite application
- Wallet integration via ethers.js
- Client-side file encryption
- IPFS upload via web3.storage

### Backend

- Express.js API server
- Heartbeat tracking with signature verification
- SQLite database for persistence
- Cron job for inactivity monitoring
- Relayer script for force release operations

## Prerequisites

- Node.js 18+
- npm or yarn
- MetaMask or compatible Web3 wallet
- web3.storage account (for IPFS uploads)
- Docker and Docker Compose (for containerized setup)

## Quick Start

### 1. Clone and Install

```bash
git clone <repository-url>
cd willlocker
npm install
cd frontend && npm install && cd ..
cd backend && npm install && cd ..
```

### 2. Environment Setup

Copy `env.example` to `.env` and fill in the values:

```bash
cp env.example .env
```

Required environment variables:
- `VITE_WEB3STORAGE_TOKEN` - Get from [web3.storage](https://web3.storage)
- `RELAYER_API_KEY` - Generate a secure random string
- `RELAYER_PRIVATE_KEY` - Private key for relayer wallet (WillLockerV2 only)

### 3. Local Development

#### Option A: Docker Compose (Recommended)

```bash
# Start all services
docker-compose up

# In another terminal, deploy contracts
npm run deploy:local
```

#### Option B: Manual Setup

**Terminal 1: Start Hardhat node**
```bash
npx hardhat node
```

**Terminal 2: Deploy contracts**
```bash
npm run deploy:local
# Copy the WillRegistry address to .env as VITE_REGISTRY_ADDRESS
```

**Terminal 3: Start backend**
```bash
cd backend
npm start
```

**Terminal 4: Start frontend**
```bash
cd frontend
npm run dev
```

### 4. Access the Application

- Frontend: http://localhost:3000
- Backend API: http://localhost:5000
- Hardhat node: http://localhost:8545

## Usage

### Creating a Will

1. Connect your wallet
2. Navigate to "Create Will"
3. Upload your will file
4. Enter beneficiary address
5. Set unlock date/time
6. Enter encryption passphrase (save this securely!)
7. Submit - file is encrypted, uploaded to IPFS, and stored on-chain

### Viewing Your Will

1. Navigate to "My Will"
2. View your locker address, beneficiary, unlock time, and status
3. Send heartbeat to indicate activity

### Claiming as Beneficiary

1. Navigate to "Beneficiary View"
2. Lookup will by owner address or locker address
3. If unlock time has passed, click "Claim Will"
4. Retrieve encrypted file from IPFS using the CID
5. Decrypt using the passphrase (provided separately by the owner)

## Testing

### Smart Contracts

```bash
npm test
```

### Backend

```bash
cd backend
npm test
```

### Frontend

```bash
cd frontend
npm test
```

## Deployment

### Testnet Deployment (Goerli/Sepolia)

1. Update `.env` with testnet RPC URL:
   ```env
   RPC_URL=https://goerli.infura.io/v3/YOUR_INFURA_KEY
   PRIVATE_KEY=your_deployer_private_key
   ```

2. Deploy contracts:
   ```bash
   npm run deploy:goerli
   # or
   npm run deploy:sepolia
   ```

3. Update frontend `.env` with deployed registry address:
   ```env
   VITE_REGISTRY_ADDRESS=0x...
   VITE_RPC_URL=https://goerli.infura.io/v3/YOUR_INFURA_KEY
   ```

4. Build and deploy frontend:
   ```bash
   cd frontend
   npm run build
   # Deploy dist/ to your hosting service (Vercel, Netlify, etc.)
   ```

5. Deploy backend to your server (Heroku, Railway, AWS, etc.)

### Production Considerations

⚠️ **Security Notes:**

- **Encryption Passphrases**: Never store passphrases on-chain or in the app. Users must save them securely.
- **Relayer Trust**: The relayer/operator has significant power. Consider:
  - Multi-sig for operator address
  - Timelock for forceRelease operations
  - Chainlink Automation or Gelato for decentralized execution
  - KYC/verification for operators
- **Access Control**: Consider additional access control layers (Lit Protocol, etc.)
- **Contract Verification**: Verify contracts on Etherscan
- **Audits**: Conduct security audits before mainnet deployment

## Project Structure

```
willlocker/
├── contracts/
│   ├── WillLocker.sol      # Core will locker contract
│   ├── WillLockerV2.sol    # Extended with operator pattern
│   └── WillRegistry.sol    # Factory contract
├── scripts/
│   └── deploy.ts            # Deployment script
├── test/
│   └── WillLocker.test.ts  # Contract tests
├── frontend/
│   ├── src/
│   │   ├── components/      # React components
│   │   └── utils/          # Utilities (crypto, contracts)
│   └── package.json
├── backend/
│   ├── server.js           # Express API server
│   ├── relayer.js          # Relayer script for forceRelease
│   └── package.json
├── docker-compose.yml      # Docker setup
├── hardhat.config.ts       # Hardhat configuration
└── README.md
```

## API Endpoints

### POST /api/heartbeat
Record owner heartbeat with signature verification.

**Body:**
```json
{
  "address": "0x...",
  "timestamp": 1234567890,
  "signature": "0x...",
  "locker": "0x..."
}
```

### GET /api/status/:owner
Get heartbeat status for an owner.

**Response:**
```json
{
  "owner": "0x...",
  "lastSeen": "2024-01-01T00:00:00.000Z",
  "locker": "0x..."
}
```

### POST /api/relayer/release
Trigger force release (requires API key).

**Headers:**
```
x-api-key: your_api_key
```

**Body:**
```json
{
  "lockerAddress": "0x..."
}
```

## Troubleshooting

### "Failed to connect wallet"
- Ensure MetaMask is installed and unlocked
- Check that you're on the correct network

### "WEB3STORAGE_TOKEN not configured"
- Get a token from [web3.storage](https://web3.storage)
- Add to `.env` as `VITE_WEB3STORAGE_TOKEN`

### "REGISTRY_ADDRESS not configured"
- Deploy contracts first: `npm run deploy:local`
- Copy the registry address to `.env`

### Backend connection issues
- Ensure backend is running on port 5000
- Check `VITE_BACKEND_URL` in frontend `.env`

## License

MIT

## Contributing

Contributions welcome! Please open an issue or submit a pull request.

## Support

For issues and questions, please open a GitHub issue.

