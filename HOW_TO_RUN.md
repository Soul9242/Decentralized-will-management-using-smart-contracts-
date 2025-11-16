# How to Run WillLocker

Complete guide to running the WillLocker decentralized will management system.

## Prerequisites

- **Node.js** 16+ (currently using v16.20.2)
- **npm** 8+ (currently using v8.19.4)
- **MetaMask** or compatible Web3 wallet (for browser)
- **web3.storage account** (optional, for IPFS uploads - get from https://web3.storage)

## Quick Start (First Time)

### 1. Install Dependencies

```powershell
# Root directory dependencies
npm install

# Frontend dependencies
cd frontend
npm install
cd ..

# Backend dependencies
cd backend
npm install
cd ..
```

### 2. Configure Environment

```powershell
# Copy environment template
cp env.example .env

# Edit .env and add:
# - VITE_WEB3STORAGE_TOKEN (get from web3.storage)
# - RELAYER_API_KEY (any random secure string)
# - RELAYER_PRIVATE_KEY (only if using WillLockerV2)
```

The registry address will be automatically set after first deployment.

### 3. Start All Services

**Option A: Use the startup script (Recommended)**
```powershell
.\start-all.ps1
```

**Option B: Manual start (3 separate terminals)**

**Terminal 1 - Hardhat Node:**
```powershell
npx hardhat node
```

**Terminal 2 - Backend:**
```powershell
cd backend
npm start
```

**Terminal 3 - Frontend:**
```powershell
cd frontend
npm run dev
```

### 4. Deploy Contracts (First Time Only)

In a new terminal:
```powershell
npm run deploy:local
```

Copy the `WillRegistry` address from output and add to `.env`:
```
VITE_REGISTRY_ADDRESS=0x5FbDB2315678afecb367f032d93F642f64180aa3
```

Restart frontend to pick up the new address.

## Daily Startup (After Initial Setup)

### Quick Start
```powershell
.\start-all.ps1
```

### Manual Start
1. Start Hardhat: `npx hardhat node`
2. Start Backend: `cd backend && npm start`
3. Start Frontend: `cd frontend && npm run dev`

## Access the Application

- **Frontend**: http://localhost:3000
- **Backend API**: http://localhost:5000
- **Hardhat Node**: http://localhost:8545

## Available Commands

### Root Directory

```powershell
# Install dependencies
npm install

# Compile contracts
npm run compile

# Run contract tests
npm test

# Deploy to local network
npm run deploy:local

# Deploy to Goerli testnet
npm run deploy:goerli

# Deploy to Sepolia testnet
npm run deploy:sepolia

# Lint code
npm run lint
```

### Frontend

```powershell
cd frontend

# Start development server
npm run dev

# Build for production
npm run build

# Preview production build
npm run preview

# Run tests
npm test

# Lint code
npm run lint
```

### Backend

```powershell
cd backend

# Start server
npm start

# Start with auto-reload (dev mode)
npm run dev

# Run relayer script
npm run relayer

# Run tests
npm test
```

## Service URLs

| Service | URL | Description |
|---------|-----|-------------|
| Frontend | http://localhost:3000 | React application |
| Backend API | http://localhost:5000 | Express API server |
| Hardhat Node | http://localhost:8545 | Local blockchain |

## Environment Variables

### Required for Frontend (.env)
```
VITE_REGISTRY_ADDRESS=0x5FbDB2315678afecb367f032d93F642f64180aa3
VITE_WEB3STORAGE_TOKEN=your_token_here
VITE_RPC_URL=http://localhost:8545
VITE_BACKEND_URL=http://localhost:5000
```

### Required for Backend (.env)
```
RPC_URL=http://localhost:8545
PORT=5000
DB_PATH=./backend/db.json
RELAYER_API_KEY=your_secure_api_key
INACTIVITY_WINDOW_MS=2592000000
RELAYER_PRIVATE_KEY=your_relayer_key (optional)
```

## Troubleshooting

### Frontend won't start
- **Error**: `crypto$2.getRandomValues is not a function`
  - **Solution**: Already fixed - using Vite 4.5.0 for Node 16 compatibility
- **Port 3000 already in use**
  - Close other applications using port 3000
  - Or change port in `frontend/vite.config.js`

### Backend won't start
- **Error**: `better-sqlite3` build errors
  - **Solution**: Already fixed - using JSON file storage instead
- **Port 5000 already in use**
  - Close other applications using port 5000
  - Or change `PORT` in `.env`

### Hardhat node won't start
- **Error**: Port 8545 already in use
  - Close other Hardhat instances
  - Or change port in `hardhat.config.ts`

### Contracts won't deploy
- Make sure Hardhat node is running first
- Check that deployer account has ETH (auto-funded on local network)
- Verify `RPC_URL` in `.env` points to correct network

### Frontend can't connect to contracts
- Verify `VITE_REGISTRY_ADDRESS` is set in `.env`
- Make sure Hardhat node is running
- Check browser console for errors
- Ensure MetaMask is connected to Localhost:8545 network

### IPFS upload fails
- Get a token from https://web3.storage
- Add `VITE_WEB3STORAGE_TOKEN` to `.env`
- Restart frontend after adding token

## Stopping Services

### Stop All Services
Close all PowerShell windows running the services, or:

```powershell
# Stop all Node processes
Get-Process node | Stop-Process -Force
```

### Stop Individual Services
- **Hardhat**: Close the Hardhat window or press `Ctrl+C`
- **Backend**: Close the backend window or press `Ctrl+C`
- **Frontend**: Close the frontend window or press `Ctrl+C`

## Testing the Application

### 1. Create a Will
1. Open http://localhost:3000
2. Connect MetaMask wallet
3. Go to "Create Will"
4. Upload a file, set beneficiary, unlock time, and passphrase
5. Submit (file is encrypted and uploaded to IPFS)

### 2. View Your Will
1. Go to "My Will"
2. View locker address, beneficiary, unlock time
3. Send heartbeat to indicate activity

### 3. Claim as Beneficiary
1. Switch to beneficiary wallet in MetaMask
2. Go to "Beneficiary View"
3. Lookup will by owner or locker address
4. Claim after unlock time (or use forceRelease if operator)

## Production Deployment

See `DEPLOYMENT.md` for detailed production deployment instructions.

## Need Help?

- Check `README.md` for full documentation
- Check `SECURITY.md` for security considerations
- Review error messages in service windows
- Check browser console for frontend errors

## Quick Reference

```powershell
# Full setup (first time)
npm install
cd frontend && npm install && cd ..
cd backend && npm install && cd ..
cp env.example .env
# Edit .env with your values
npx hardhat node  # Terminal 1
cd backend && npm start  # Terminal 2
cd frontend && npm run dev  # Terminal 3
npm run deploy:local  # Terminal 4

# Daily startup
.\start-all.ps1

# Or manually:
npx hardhat node
cd backend && npm start
cd frontend && npm run dev
```

