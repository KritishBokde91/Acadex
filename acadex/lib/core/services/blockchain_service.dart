import 'dart:convert';
import 'dart:math';
import 'package:web3dart/web3dart.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'certificate_storage_service.dart';

class BlockchainService {
  static const String _rpcUrl = 'https://dapps.shardeum.org';
  static const String _chainId = '8081'; // Shardeum Sphinx 1.X
  
  // Contract addresses on Shardeum (for reference)
  // EduCredit: 0xAc533ACA07f0DB3e5752A7Bd6F49d8D00AA6CF80
  // BadgeNFT: 0x94cEf497dA1bbA37669914EEd1c5165337946f61
  // CertificateNFT: 0x80acdf7e4d9c172e7c5aFf1f6b62A3427b723438
  
  late Web3Client _client;
  late Credentials _credentials;
  
  // Note: Using demo mode for blockchain interactions
  // In production, these would be real smart contract ABIs
  
  BlockchainService() {
    _client = Web3Client(_rpcUrl, http.Client());
  }
  
  Future<void> initializeWallet(String privateKey) async {
    try {
      _credentials = EthPrivateKey.fromHex(privateKey);
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('private_key', privateKey);
    } catch (e) {
      throw Exception('Invalid private key: $e');
    }
  }
  
  Future<void> loadWallet() async {
    final prefs = await SharedPreferences.getInstance();
    final privateKey = prefs.getString('private_key');
    if (privateKey == null) {
      throw Exception('No wallet found. Please create or import a wallet.');
    }
    _credentials = EthPrivateKey.fromHex(privateKey);
  }
  
  Future<String> createWallet() async {
    final credentials = EthPrivateKey.createRandom(Random.secure());
    final privateKey = credentials.privateKey;
    final address = credentials.address;
    
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('private_key', privateKey.toString());
    await prefs.setString('wallet_address', address.hex);
    
    _credentials = credentials;
    return address.hex;
  }
  
  Future<String> getWalletAddress() async {
    if (_credentials == null) {
      await loadWallet();
    }
    return _credentials.address.hex;
  }
  
  Future<bool> hasWallet() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.containsKey('private_key');
  }
  
  // EduCredit functions
  Future<String> mintCredits(String studentAddress, int amount) async {
    try {
      // For demo purposes, store credits locally
      final prefs = await SharedPreferences.getInstance();
      final currentCredits = prefs.getInt('demo_credits_$studentAddress') ?? 0;
      await prefs.setInt('demo_credits_$studentAddress', currentCredits + amount);
      
      // Generate mock transaction hash
      final mockTxHash = '0x${DateTime.now().millisecondsSinceEpoch.toRadixString(16)}${studentAddress.substring(2, 10)}';
      
      return mockTxHash;
    } catch (e) {
      throw Exception('Failed to mint credits: $e');
    }
  }
  
  Future<int> getCreditsBalance(String address) async {
    try {
      // For demo purposes, get credits from local storage
      final prefs = await SharedPreferences.getInstance();
      return prefs.getInt('demo_credits_$address') ?? 0;
    } catch (e) {
      throw Exception('Failed to get credits balance: $e');
    }
  }
  
  // BadgeNFT functions
  Future<String> mintBadge(String studentAddress) async {
    try {
      // For demo purposes, simulate badge minting
      await Future.delayed(const Duration(seconds: 1));
      
      // Store badge status locally
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('demo_badge_$studentAddress', true);
      
      // Generate mock transaction hash
      final mockTxHash = '0x${DateTime.now().millisecondsSinceEpoch.toRadixString(16)}${studentAddress.substring(2, 10)}';
      
      return mockTxHash;
    } catch (e) {
      throw Exception('Failed to mint badge: $e');
    }
  }
  
  Future<bool> hasBadge(String address) async {
    try {
      // For demo purposes, check badge status from local storage
      final prefs = await SharedPreferences.getInstance();
      return prefs.getBool('demo_badge_$address') ?? false;
    } catch (e) {
      throw Exception('Failed to check badge status: $e');
    }
  }
  
  // CertificateNFT functions
  Future<String> mintCertificate({
    required String studentAddress,
    required String studentName,
    required String eventName,
    required String eventDate,
    required String location,
    required String studentId,
    required String instituteId,
  }) async {
    try {
      // For demo purposes, simulate the transaction
      // In production, this would interact with the real blockchain
      await Future.delayed(const Duration(seconds: 2));
      
      // Generate a mock transaction hash
      final mockTxHash = '0x${DateTime.now().millisecondsSinceEpoch.toRadixString(16)}${studentAddress.substring(2, 10)}';
      
      // Store certificate data in shared storage
      final certificateData = {
        'studentAddress': studentAddress,
        'studentName': studentName,
        'eventName': eventName,
        'eventDate': eventDate,
        'location': location,
        'studentId': studentId,
        'instituteId': instituteId,
        'txHash': mockTxHash,
        'timestamp': DateTime.now().toIso8601String(),
      };
      
      await CertificateStorageService.storeCertificate(certificateData);
      
      return mockTxHash;
    } catch (e) {
      throw Exception('Failed to mint certificate: $e');
    }
  }
  
  Future<Map<String, dynamic>> getCertificate(int tokenId) async {
    try {
      // Get certificate from shared storage
      final allCertificates = await CertificateStorageService.getAllCertificates();
      
      if (tokenId >= allCertificates.length) {
        throw Exception('Certificate not found');
      }
      
      final certData = allCertificates[tokenId];
      return {
        'studentName': certData['studentName'],
        'eventName': certData['eventName'],
        'eventDate': certData['eventDate'],
        'location': certData['location'],
        'studentId': certData['studentId'],
        'instituteId': certData['instituteId'],
        'issuedBy': certData['studentAddress'], // For demo, use student address
        'txHash': certData['txHash'],
        'timestamp': certData['timestamp'],
        'id': certData['id'],
        'qrData': certData['qrData'],
      };
    } catch (e) {
      throw Exception('Failed to get certificate: $e');
    }
  }
  
  Future<List<int>> getStudentCertificates(String address) async {
    try {
      // Get certificates from shared storage
      final certificates = await CertificateStorageService.getCertificatesForStudent(address);
      
      final List<int> tokenIds = [];
      for (int i = 0; i < certificates.length; i++) {
        tokenIds.add(i);
      }
      
      return tokenIds;
    } catch (e) {
      throw Exception('Failed to get student certificates: $e');
    }
  }
  
  Future<Map<String, dynamic>> getStudentStats(String address) async {
    try {
      // Calculate stats from shared storage
      final certificates = await CertificateStorageService.getCertificatesForStudent(address);
      final prefs = await SharedPreferences.getInstance();
      final credits = prefs.getInt('demo_credits_$address') ?? 0;
      final hasBadge = prefs.getBool('demo_badge_$address') ?? false;
      
      return {
        'certificateCount': certificates.length,
        'creditsBalance': credits,
        'hasBadge': hasBadge,
      };
    } catch (e) {
      throw Exception('Failed to get student stats: $e');
    }
  }
  
  Future<String> claimBadge() async {
    try {
      // For demo purposes, simulate badge claiming
      await Future.delayed(const Duration(seconds: 1));
      
      final walletAddress = await getWalletAddress();
      
      // Store badge status locally
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('demo_badge_$walletAddress', true);
      
      // Generate mock transaction hash
      final mockTxHash = '0x${DateTime.now().millisecondsSinceEpoch.toRadixString(16)}${walletAddress.substring(2, 10)}';
      
      return mockTxHash;
    } catch (e) {
      throw Exception('Failed to claim badge: $e');
    }
  }
  
  Future<String> verifyCertificate(String certificateHash) async {
    // This would typically involve checking the certificate hash against the blockchain
    // For now, we'll simulate verification
    try {
      // In a real implementation, you would:
      // 1. Decode the certificate hash
      // 2. Query the blockchain for the certificate
      // 3. Verify the certificate data
      
      // Simulate verification delay
      await Future.delayed(const Duration(seconds: 2));
      
      // For demo purposes, return success
      return 'Certificate verified successfully';
    } catch (e) {
      throw Exception('Certificate verification failed: $e');
    }
  }

  Future<Map<String, dynamic>?> verifyCertificateByQR(String qrData) async {
    try {
      final certificate = await CertificateStorageService.verifyCertificateByQR(qrData);
      return certificate;
    } catch (e) {
      throw Exception('Failed to verify certificate by QR: $e');
    }
  }
  
  void dispose() {
    _client.dispose();
  }
}
