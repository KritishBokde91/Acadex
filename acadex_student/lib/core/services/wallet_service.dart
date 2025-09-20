import 'dart:math';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:crypto/crypto.dart';
import 'dart:convert';

class WalletService {
  static const String _walletKey = 'wallet_private_key';
  static const String _walletAddressKey = 'wallet_address';
  static const String _walletNameKey = 'wallet_name';
  
  // Generate a random private key for demo purposes
  static String generatePrivateKey() {
    final random = Random.secure();
    final bytes = List<int>.generate(32, (i) => random.nextInt(256));
    return bytes.map((byte) => byte.toRadixString(16).padLeft(2, '0')).join();
  }
  
  // Generate wallet address from private key (simplified)
  static String generateAddressFromPrivateKey(String privateKey) {
    final bytes = utf8.encode(privateKey);
    final digest = sha256.convert(bytes);
    final address = '0x${digest.toString().substring(0, 40)}';
    return address;
  }
  
  // Save wallet to local storage
  static Future<void> saveWallet({
    required String privateKey,
    required String address,
    String? name,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_walletKey, privateKey);
    await prefs.setString(_walletAddressKey, address);
    if (name != null) {
      await prefs.setString(_walletNameKey, name);
    }
  }
  
  // Load wallet from local storage
  static Future<Map<String, String>?> loadWallet() async {
    final prefs = await SharedPreferences.getInstance();
    final privateKey = prefs.getString(_walletKey);
    final address = prefs.getString(_walletAddressKey);
    final name = prefs.getString(_walletNameKey);
    
    if (privateKey != null && address != null) {
      return {
        'privateKey': privateKey,
        'address': address,
        'name': name ?? 'My Wallet',
      };
    }
    return null;
  }
  
  // Check if wallet exists
  static Future<bool> hasWallet() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.containsKey(_walletKey);
  }
  
  // Create new wallet
  static Future<Map<String, String>> createWallet({String? name}) async {
    final privateKey = generatePrivateKey();
    final address = generateAddressFromPrivateKey(privateKey);
    
    await saveWallet(
      privateKey: privateKey,
      address: address,
      name: name ?? 'My Wallet',
    );
    
    return {
      'privateKey': privateKey,
      'address': address,
      'name': name ?? 'My Wallet',
    };
  }
  
  // Import wallet from private key
  static Future<Map<String, String>> importWallet({
    required String privateKey,
    String? name,
  }) async {
    // Validate private key format
    if (privateKey.length != 64) {
      throw Exception('Invalid private key format');
    }
    
    final address = generateAddressFromPrivateKey(privateKey);
    
    await saveWallet(
      privateKey: privateKey,
      address: address,
      name: name ?? 'Imported Wallet',
    );
    
    return {
      'privateKey': privateKey,
      'address': address,
      'name': name ?? 'Imported Wallet',
    };
  }
  
  // Delete wallet
  static Future<void> deleteWallet() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_walletKey);
    await prefs.remove(_walletAddressKey);
    await prefs.remove(_walletNameKey);
  }
  
  // Get wallet address
  static Future<String?> getWalletAddress() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_walletAddressKey);
  }
  
  // Get wallet name
  static Future<String?> getWalletName() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_walletNameKey);
  }
  
  // Update wallet name
  static Future<void> updateWalletName(String name) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_walletNameKey, name);
  }
  
  // Validate Ethereum address format
  static bool isValidAddress(String address) {
    if (!address.startsWith('0x')) return false;
    if (address.length != 42) return false;
    
    final hexPattern = RegExp(r'^[0-9a-fA-F]+$');
    return hexPattern.hasMatch(address.substring(2));
  }
  
  // Validate private key format
  static bool isValidPrivateKey(String privateKey) {
    if (privateKey.length != 64) return false;
    
    final hexPattern = RegExp(r'^[0-9a-fA-F]+$');
    return hexPattern.hasMatch(privateKey);
  }
  
  // Format address for display (show first 6 and last 4 characters)
  static String formatAddress(String address) {
    if (address.length < 10) return address;
    return '${address.substring(0, 6)}...${address.substring(address.length - 4)}';
  }
  
  // Get wallet info for display
  static Future<Map<String, String>?> getWalletInfo() async {
    final wallet = await loadWallet();
    if (wallet == null) return null;
    
    return {
      'address': wallet['address']!,
      'formattedAddress': formatAddress(wallet['address']!),
      'name': wallet['name']!,
    };
  }
}
