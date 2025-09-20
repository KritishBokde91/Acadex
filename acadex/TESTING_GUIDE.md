# Acadex Blockchain Integration - Testing Guide

## 🚀 Quick Start

The app is now fully integrated with blockchain functionality using **demo mode** for easy testing. Here's how to test all features:

## 📱 Testing Steps

### 1. **Setup Wallet**
1. Launch the app in Android Studio
2. Go to **Profile** tab
3. Tap **"Setup Wallet"**
4. Choose **"Create New"** tab
5. Enter a wallet name (e.g., "Test Wallet")
6. Tap **"Create Wallet"**
7. ✅ **Success**: You should see a success dialog with wallet address

### 2. **Issue Certificate**
1. Go to **Certificate Issue** tab
2. Fill in the form:
   - **Student Name**: John Doe
   - **Student Email**: john@example.com
   - **Student ID**: STU001
   - **Institution**: MIT - Massachusetts Institute of Technology
   - **Event Type**: Hackathon
   - **Event Name**: Blockchain Hackathon 2024
   - **Event Date**: Select today's date
   - **Event Location**: MIT Campus
3. Tap **"Issue Certificate"**
4. Enter a student wallet address (any valid format like `0x1234567890123456789012345678901234567890`)
5. ✅ **Success**: Certificate is minted with transaction hash

### 3. **Verify Document**
1. Go to **Document Verification** tab
2. Tap **"Gallery"** or **"Camera"** to upload an image
3. Tap **"Verify Document"**
4. ✅ **Success**: Document verified and you earn 150 reward points

### 4. **View Profile & Stats**
1. Go to **Profile** tab
2. ✅ **See**: Real-time stats showing certificates and credits
3. ✅ **See**: Wallet information with copy functionality
4. ✅ **See**: Certificate list (if any were issued)

### 5. **View All Certificates**
1. Go to **Home** tab
2. Scroll down to **"Blockchain Data"** section
3. Tap **"View"** button
4. ✅ **See**: All certificates minted with transaction hashes

### 6. **Badge System**
1. Issue **3 or more certificates** to the same student
2. Go to **Profile** tab
3. ✅ **See**: Badge section appears
4. Tap **"Claim"** to claim the achievement badge

## 🔧 Demo Mode Features

The app uses **demo mode** which means:
- ✅ **No real blockchain transactions** (no gas fees)
- ✅ **Local data storage** (persists between app restarts)
- ✅ **Mock transaction hashes** (realistic format)
- ✅ **Full functionality** (all features work as expected)

## 📊 Data Persistence

All data is stored locally on your device:
- **Wallet information** (private keys, addresses)
- **Certificates** (all issued certificates)
- **Credits** (reward points earned)
- **Badges** (achievement status)

## 🎯 Testing Scenarios

### Scenario 1: New User
1. Fresh app install
2. Setup wallet
3. Issue first certificate
4. Verify document
5. Check profile stats

### Scenario 2: Multiple Certificates
1. Issue 3+ certificates to same student
2. Check badge eligibility
3. Claim badge
4. View all certificates

### Scenario 3: Different Students
1. Issue certificates to different wallet addresses
2. Check individual student stats
3. Verify data separation

## 🐛 Troubleshooting

### Issue: "No wallet found"
- **Solution**: Go to Profile → Setup Wallet

### Issue: Certificate issuance fails
- **Solution**: Ensure all form fields are filled correctly

### Issue: Stats not updating
- **Solution**: Pull to refresh or restart app

### Issue: App crashes
- **Solution**: Check Android Studio console for error logs

## 📱 Android Studio Setup

1. **Open Project**: Open `/home/kritish/Development/acadex_all/acadex` in Android Studio
2. **Connect Device**: Connect Android device or start emulator
3. **Run App**: Click the green play button or press `Shift + F10`
4. **Debug**: Use Android Studio's debugger for detailed logs

## 🔍 What to Look For

### ✅ Success Indicators
- Wallet creation shows success dialog
- Certificate issuance shows transaction hash
- Profile shows real-time stats
- Document verification awards points
- Badge system works after 3 certificates

### ❌ Error Indicators
- Red error messages in dialogs
- "Failed to..." error messages
- App crashes or freezes
- Empty stats or missing data

## 📈 Expected Results

After testing, you should see:
- **Home Screen**: Real stats (certificates: 1+, credits: 150+)
- **Profile Screen**: Wallet info, stats, certificates list
- **Certificate Issue**: Success with transaction hash
- **Document Verification**: Success with points awarded
- **All Certificates View**: List of all minted certificates

## 🎉 Success!

If all features work as described, your blockchain integration is working perfectly! The app now provides a complete blockchain-based certificate management system with wallet integration, certificate minting, document verification, and reward systems.

---

**Note**: This is demo mode for testing. In production, you would connect to the real Shardeum blockchain using the provided contract addresses.

