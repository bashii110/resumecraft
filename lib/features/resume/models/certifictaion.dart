class Certification {
  final String id;
  final String name;
  final String issuer;
  final String credentialId;
  final DateTime issueDate;
  final DateTime? expiryDate;

  Certification({
    required this.id,
    required this.name,
    required this.issuer,
    required this.issueDate,
    this.expiryDate,
    required this.credentialId,
  });

  // ✅ Add copyWith
  Certification copyWith({
    String? id,
    String? name,
    String? issuer,
    String? credentialId,
    DateTime? issueDate,
    DateTime? expiryDate,
  }) {
    return Certification(
      id: id ?? this.id,
      name: name ?? this.name,
      issuer: issuer ?? this.issuer,
      credentialId: credentialId ?? this.credentialId,
      issueDate: issueDate ?? this.issueDate,
      expiryDate: expiryDate ?? this.expiryDate,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'issuer': issuer,
    'issueDate': issueDate.toIso8601String(),
    'expiryDate': expiryDate?.toIso8601String(),
    'credentialId': credentialId,
  };

  factory Certification.fromJson(Map<String, dynamic> json) => Certification(
    id: json['id'],
    name: json['name'],
    issuer: json['issuer'],
    issueDate: DateTime.parse(json['issueDate']),
    expiryDate: json['expiryDate'] != null
        ? DateTime.parse(json['expiryDate'])
        : null,
    credentialId: json['credentialId'],
  );
}
