class Certification {
  final String id, name, issuer, credentialId;
  final DateTime issueDate;
  final DateTime? expiryDate;

  Certification({
    required this.id,
    required this.name,
    required this.issuer,
    required this.issueDate,
    this.expiryDate, // ✅ CONNECTED
    required this.credentialId,
  });

  Map<String, dynamic> toJson() => {
    'id': id, 'name': name, 'issuer': issuer,
    'issueDate': issueDate.toIso8601String(),
    'expiryDate': expiryDate?.toIso8601String(),
    'credentialId': credentialId,
  };

  factory Certification.fromJson(Map<String, dynamic> json) => Certification(
    id: json['id'], name: json['name'], issuer: json['issuer'],
    issueDate: DateTime.parse(json['issueDate']),
    credentialId: json['credentialId'],
  );
}