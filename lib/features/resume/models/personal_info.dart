class PersonalInfo {
  final String fullName, email, phone, location, linkedin, github, website, summary;

  PersonalInfo({
    required this.fullName,
    required this.email,
    required this.phone,
    required this.location,
    required this.linkedin,
    required this.github,
    required this.website,
    required this.summary,
  });

  factory PersonalInfo.empty() => PersonalInfo(
    fullName: '', email: '', phone: '', location: '',
    linkedin: '', github: '', website: '', summary: '',
  );

  Map<String, dynamic> toJson() => {
    'fullName': fullName, 'email': email, 'phone': phone, 'location': location,
    'linkedin': linkedin, 'github': github, 'website': website, 'summary': summary,
  };

  factory PersonalInfo.fromJson(Map<String, dynamic> json) => PersonalInfo(
    fullName: json['fullName'] ?? '', email: json['email'] ?? '',
    phone: json['phone'] ?? '', location: json['location'] ?? '',
    linkedin: json['linkedin'] ?? '', github: json['github'] ?? '',
    website: json['website'] ?? '', summary: json['summary'] ?? '',
  );

  PersonalInfo copyWith({
    String? fullName, String? email, String? phone, String? location,
    String? linkedin, String? github, String? website, String? summary,
  }) => PersonalInfo(
    fullName: fullName ?? this.fullName,
    email: email ?? this.email,
    phone: phone ?? this.phone,
    location: location ?? this.location,
    linkedin: linkedin ?? this.linkedin,
    github: github ?? this.github,
    website: website ?? this.website,
    summary: summary ?? this.summary,
  );
}