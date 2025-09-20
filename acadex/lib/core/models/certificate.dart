class Certificate {
  final int tokenId;
  final String studentName;
  final String eventName;
  final String eventDate;
  final String location;
  final String studentId;
  final String instituteId;
  final String issuedBy;
  final String? transactionHash;
  final DateTime? issuedAt;
  final String? qrData;
  final String? txHash;
  final String? timestamp;
  final String? id;
  
  Certificate({
    required this.tokenId,
    required this.studentName,
    required this.eventName,
    required this.eventDate,
    required this.location,
    required this.studentId,
    required this.instituteId,
    required this.issuedBy,
    this.transactionHash,
    this.issuedAt,
    this.qrData,
    this.txHash,
    this.timestamp,
    this.id,
  });
  
  factory Certificate.fromMap(Map<String, dynamic> map) {
    return Certificate(
      tokenId: map['tokenId'] ?? 0,
      studentName: map['studentName'] ?? '',
      eventName: map['eventName'] ?? '',
      eventDate: map['eventDate'] ?? '',
      location: map['location'] ?? '',
      studentId: map['studentId'] ?? '',
      instituteId: map['instituteId'] ?? '',
      issuedBy: map['issuedBy'] ?? '',
      transactionHash: map['transactionHash'],
      issuedAt: map['issuedAt'] != null ? DateTime.parse(map['issuedAt']) : null,
      qrData: map['qrData'],
      txHash: map['txHash'],
      timestamp: map['timestamp'],
      id: map['id'],
    );
  }
  
  Map<String, dynamic> toMap() {
    return {
      'tokenId': tokenId,
      'studentName': studentName,
      'eventName': eventName,
      'eventDate': eventDate,
      'location': location,
      'studentId': studentId,
      'instituteId': instituteId,
      'issuedBy': issuedBy,
      'transactionHash': transactionHash,
      'issuedAt': issuedAt?.toIso8601String(),
    };
  }
  
  Certificate copyWith({
    int? tokenId,
    String? studentName,
    String? eventName,
    String? eventDate,
    String? location,
    String? studentId,
    String? instituteId,
    String? issuedBy,
    String? transactionHash,
    DateTime? issuedAt,
  }) {
    return Certificate(
      tokenId: tokenId ?? this.tokenId,
      studentName: studentName ?? this.studentName,
      eventName: eventName ?? this.eventName,
      eventDate: eventDate ?? this.eventDate,
      location: location ?? this.location,
      studentId: studentId ?? this.studentId,
      instituteId: instituteId ?? this.instituteId,
      issuedBy: issuedBy ?? this.issuedBy,
      transactionHash: transactionHash ?? this.transactionHash,
      issuedAt: issuedAt ?? this.issuedAt,
    );
  }
  
  @override
  String toString() {
    return 'Certificate(tokenId: $tokenId, studentName: $studentName, eventName: $eventName, eventDate: $eventDate, location: $location, studentId: $studentId, instituteId: $instituteId, issuedBy: $issuedBy, transactionHash: $transactionHash, issuedAt: $issuedAt)';
  }
  
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    
    return other is Certificate &&
        other.tokenId == tokenId &&
        other.studentName == studentName &&
        other.eventName == eventName &&
        other.eventDate == eventDate &&
        other.location == location &&
        other.studentId == studentId &&
        other.instituteId == instituteId &&
        other.issuedBy == issuedBy &&
        other.transactionHash == transactionHash &&
        other.issuedAt == issuedAt;
  }
  
  @override
  int get hashCode {
    return tokenId.hashCode ^
        studentName.hashCode ^
        eventName.hashCode ^
        eventDate.hashCode ^
        location.hashCode ^
        studentId.hashCode ^
        instituteId.hashCode ^
        issuedBy.hashCode ^
        transactionHash.hashCode ^
        issuedAt.hashCode;
  }
}

class StudentStats {
  final int certificateCount;
  final int creditsBalance;
  final bool hasBadge;
  
  StudentStats({
    required this.certificateCount,
    required this.creditsBalance,
    required this.hasBadge,
  });
  
  factory StudentStats.fromMap(Map<String, dynamic> map) {
    return StudentStats(
      certificateCount: map['certificateCount'] ?? 0,
      creditsBalance: map['creditsBalance'] ?? 0,
      hasBadge: map['hasBadge'] ?? false,
    );
  }
  
  Map<String, dynamic> toMap() {
    return {
      'certificateCount': certificateCount,
      'creditsBalance': creditsBalance,
      'hasBadge': hasBadge,
    };
  }
  
  @override
  String toString() {
    return 'StudentStats(certificateCount: $certificateCount, creditsBalance: $creditsBalance, hasBadge: $hasBadge)';
  }
  
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    
    return other is StudentStats &&
        other.certificateCount == certificateCount &&
        other.creditsBalance == creditsBalance &&
        other.hasBadge == hasBadge;
  }
  
  @override
  int get hashCode {
    return certificateCount.hashCode ^
        creditsBalance.hashCode ^
        hasBadge.hashCode;
  }
}
