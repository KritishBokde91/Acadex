# Blockchain Integration for Acadex

This document describes the blockchain integration implemented in the Acadex Flutter application.

## Overview

The app now integrates with the Shardeum blockchain network to provide:
- Certificate minting as NFTs
- EduCredit token rewards
- Achievement badges
- Document verification on blockchain

## Smart Contracts

The following smart contracts are deployed on Shardeum:

- **EduCredit**: `0xAc533ACA07f0DB3e5752A7Bd6F49d8D00AA6CF80`
- **BadgeNFT**: `0x94cEf497dA1bbA37669914EEd1c5165337946f61`
- **CertificateNFT**: `0x80acdf7e4d9c172e7c5aFf1f6b62A3427b723438`

## Features Implemented

### 1. Wallet Management
- Create new wallets
- Import existing wallets
- Secure private key storage
- Wallet address display and copying

### 2. Certificate Issuance
- Mint certificates as NFTs on blockchain
- Real-time transaction hash display
- Student wallet address input
- Certificate data stored on-chain

### 3. Document Verification
- Verify certificates against blockchain
- Award EduCredit tokens for verification
- QR code and image scanning support

### 4. Profile Management
- Display real-time blockchain stats
- Show certificate count and credit balance
- Badge claiming functionality
- Certificate history

### 5. Home Dashboard
- Real-time stats from blockchain
- Wallet setup prompts
- Dynamic content based on wallet status

## Technical Implementation

### Dependencies Added
```yaml
web3dart: ^2.7.3
http: ^1.1.0
shared_preferences: ^2.2.2
crypto: ^3.0.3
convert: ^3.1.1
```

### Key Services

#### BlockchainService
- Handles all blockchain interactions
- Manages wallet operations
- Interacts with smart contracts
- Provides certificate verification

#### WalletService
- Manages wallet creation and import
- Handles secure storage
- Validates addresses and private keys

#### Certificate Model
- Represents certificate data
- Handles serialization/deserialization
- Manages student statistics

## Usage

### First Time Setup
1. Launch the app
2. Navigate to Profile tab
3. Tap "Setup Wallet"
4. Create new wallet or import existing one

### Issuing Certificates
1. Go to Certificate Issue screen
2. Fill in student and event details
3. Enter student's wallet address
4. Confirm and mint certificate

### Verifying Documents
1. Go to Document Verification screen
2. Scan QR code or upload image
3. Certificate is verified on blockchain
4. Earn EduCredit tokens

### Viewing Profile
1. Go to Profile tab
2. View real-time blockchain stats
3. See all issued certificates
4. Claim achievement badges

## Network Configuration

- **Network**: Shardeum Testnet
- **RPC URL**: https://hackathon.shardeum.org/
- **Chain ID**: 8082

## Security Notes

- Private keys are stored securely on device
- All transactions are signed locally
- No private keys are transmitted over network
- Wallet addresses are validated before use

## Future Enhancements

- Multi-signature wallet support
- Batch certificate issuance
- Advanced certificate templates
- Integration with external wallet providers
- Offline transaction support

## Troubleshooting

### Common Issues

1. **"No wallet found" error**
   - Solution: Create or import a wallet first

2. **Transaction failures**
   - Check network connection
   - Ensure sufficient gas fees
   - Verify contract addresses

3. **Certificate verification fails**
   - Ensure certificate exists on blockchain
   - Check certificate hash format
   - Verify network connectivity

### Support

For technical support or questions about the blockchain integration, please refer to the smart contract documentation or contact the development team.


