# Deployment Guide

## Local Development

### Prerequisites
- Node.js 18+
- Docker and Docker Compose (optional)

### Quick Start with Docker

```bash
# 1. Copy environment file
cp env.example .env

# 2. Update .env with your values:
#    - VITE_WEB3STORAGE_TOKEN (get from web3.storage)
#    - RELAYER_API_KEY (generate a random string)
#    - RELAYER_PRIVATE_KEY (for WillLockerV2, optional)

# 3. Start all services
docker-compose up

# 4. In another terminal, deploy contracts
npm install
npm run deploy:local

# 5. Copy the WillRegistry address from output to .env:
#    VITE_REGISTRY_ADDRESS=0x...

# 6. Restart frontend to pick up new env vars
#    (or update docker-compose.yml with the address)
```

### Manual Setup

**Terminal 1: Hardhat Node**
```bash
npm install
npx hardhat node
```

**Terminal 2: Deploy Contracts**
```bash
npm run deploy:local
# Copy WillRegistry address to .env
```

**Terminal 3: Backend**
```bash
cd backend
npm install
npm start
```

**Terminal 4: Frontend**
```bash
cd frontend
npm install
npm run dev
```

## Testnet Deployment

### Goerli/Sepolia

1. **Get Testnet RPC**
   - Sign up at [Infura](https://infura.io) or [Alchemy](https://alchemy.com)
   - Create a project and get your RPC URL

2. **Fund Deployer Wallet**
   - Get testnet ETH from a faucet
   - [Goerli Faucet](https://goerlifaucet.com/)
   - [Sepolia Faucet](https://sepoliafaucet.com/)

3. **Update .env**
   ```env
   RPC_URL=https://goerli.infura.io/v3/YOUR_KEY
   PRIVATE_KEY=your_deployer_private_key
   ```

4. **Deploy Contracts**
   ```bash
   npm run deploy:goerli
   # or
   npm run deploy:sepolia
   ```

5. **Verify Contracts (Optional)**
   ```bash
   npx hardhat verify --network goerli CONTRACT_ADDRESS ARGS
   ```

6. **Update Frontend .env**
   ```env
   VITE_REGISTRY_ADDRESS=0x... (from deployment)
   VITE_RPC_URL=https://goerli.infura.io/v3/YOUR_KEY
   ```

7. **Build Frontend**
   ```bash
   cd frontend
   npm run build
   # Deploy dist/ to Vercel, Netlify, or your hosting
   ```

8. **Deploy Backend**
   - Deploy to Heroku, Railway, AWS, etc.
   - Set environment variables in your hosting platform
   - Ensure RPC_URL points to testnet

## Production Deployment

### Security Checklist

- [ ] Contracts audited
- [ ] Contracts verified on Etherscan
- [ ] Multi-sig for operator (WillLockerV2)
- [ ] Timelock for forceRelease operations
- [ ] Rate limiting enabled
- [ ] API keys secured
- [ ] Database backups configured
- [ ] Monitoring and alerts set up
- [ ] Documentation for users on passphrase storage

### Recommended Infrastructure

**Smart Contracts:**
- Deploy to mainnet
- Use multi-sig wallet for deployment
- Verify all contracts on Etherscan
- Consider upgradeable proxy pattern for future updates

**Frontend:**
- Deploy to Vercel/Netlify with environment variables
- Enable HTTPS
- Set up custom domain
- Configure CORS properly

**Backend:**
- Use managed database (PostgreSQL recommended for production)
- Set up monitoring (Sentry, DataDog, etc.)
- Configure auto-scaling
- Use secrets management (AWS Secrets Manager, etc.)
- Set up automated backups

**Relayer:**
- Run on dedicated server or use Chainlink Automation
- Monitor relayer wallet balance
- Set up alerts for failed transactions
- Consider using Gelato or OpenZeppelin Defender

### Environment Variables (Production)

```env
# Production RPC (use reliable provider)
RPC_URL=https://mainnet.infura.io/v3/YOUR_KEY

# Secure API keys
RELAYER_API_KEY=<strong-random-string>

# Relayer wallet (use hardware wallet or secure key management)
RELAYER_PRIVATE_KEY=<secure-storage>

# Database (use managed PostgreSQL)
DATABASE_URL=postgresql://user:pass@host:5432/db

# Inactivity window (adjust as needed)
INACTIVITY_WINDOW_MS=2592000000  # 30 days
```

## Monitoring

### Key Metrics to Monitor

- Heartbeat frequency per owner
- Number of inactive owners
- Failed relayer transactions
- Contract gas usage
- Frontend error rates
- API response times

### Alerts

Set up alerts for:
- Relayer wallet low balance
- Failed forceRelease transactions
- High number of inactive owners
- Backend API downtime
- Database connection issues

## Troubleshooting

### Contract Deployment Fails
- Check RPC URL is correct
- Ensure deployer wallet has sufficient ETH
- Verify network in hardhat.config.ts matches

### Frontend Can't Connect
- Check VITE_RPC_URL is correct
- Ensure MetaMask is on correct network
- Verify VITE_REGISTRY_ADDRESS is set

### Backend Errors
- Check database file permissions
- Verify RPC_URL is accessible
- Check environment variables are set

### IPFS Upload Fails
- Verify WEB3STORAGE_TOKEN is valid
- Check file size limits
- Ensure network connectivity

