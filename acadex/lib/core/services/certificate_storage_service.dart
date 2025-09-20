import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class CertificateStorageService {
  static const String _certificatesKey = 'shared_certificates';
  
  // Store certificate data that can be accessed by both apps
  static Future<void> storeCertificate(Map<String, dynamic> certificateData) async {
    final prefs = await SharedPreferences.getInstance();
    final certificates = prefs.getStringList(_certificatesKey) ?? [];
    
    // Add certificate with unique ID
    final certificateWithId = {
      ...certificateData,
      'id': DateTime.now().millisecondsSinceEpoch.toString(),
      'qrData': _generateQRData(certificateData),
    };
    
    certificates.add(jsonEncode(certificateWithId));
    await prefs.setStringList(_certificatesKey, certificates);
  }
  
  // Get all certificates
  static Future<List<Map<String, dynamic>>> getAllCertificates() async {
    final prefs = await SharedPreferences.getInstance();
    final certificates = prefs.getStringList(_certificatesKey) ?? [];
    
    return certificates.map((cert) => jsonDecode(cert) as Map<String, dynamic>).toList();
  }
  
  // Get certificates for a specific student address
  static Future<List<Map<String, dynamic>>> getCertificatesForStudent(String studentAddress) async {
    final allCertificates = await getAllCertificates();
    return allCertificates.where((cert) => 
      cert['studentAddress'] == studentAddress
    ).toList();
  }
  
  // Get certificate by ID
  static Future<Map<String, dynamic>?> getCertificateById(String certificateId) async {
    final allCertificates = await getAllCertificates();
    try {
      return allCertificates.firstWhere((cert) => cert['id'] == certificateId);
    } catch (e) {
      return null;
    }
  }
  
  // Verify certificate by QR data
  static Future<Map<String, dynamic>?> verifyCertificateByQR(String qrData) async {
    final allCertificates = await getAllCertificates();
    try {
      return allCertificates.firstWhere((cert) => cert['qrData'] == qrData);
    } catch (e) {
      return null;
    }
  }
  
  // Generate QR data for certificate
  static String _generateQRData(Map<String, dynamic> certificateData) {
    final qrPayload = {
      'type': 'certificate',
      'id': DateTime.now().millisecondsSinceEpoch.toString(),
      'studentAddress': certificateData['studentAddress'],
      'studentName': certificateData['studentName'],
      'eventName': certificateData['eventName'],
      'eventDate': certificateData['eventDate'],
      'location': certificateData['location'],
      'studentId': certificateData['studentId'],
      'instituteId': certificateData['instituteId'],
      'txHash': certificateData['txHash'],
      'timestamp': certificateData['timestamp'],
    };
    
    return jsonEncode(qrPayload);
  }
  
  // Clear all certificates (for testing)
  static Future<void> clearAllCertificates() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_certificatesKey);
  }
}
