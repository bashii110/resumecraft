class Experience {
  final String id, jobTitle, company, location;
  final DateTime startDate;
  final DateTime? endDate;
  final bool isCurrently;
  final List<String> responsibilities;

  Experience({
    required this.id,
    required this.jobTitle,
    required this.company,
    required this.location,
    required this.startDate,
    this.endDate,
    required this.isCurrently,
    required this.responsibilities,
  });

  Map<String, dynamic> toJson() => {
    'id': id, 'jobTitle': jobTitle, 'company': company, 'location': location,
    'startDate': startDate.toIso8601String(),
    'endDate': endDate?.toIso8601String(),
    'isCurrently': isCurrently,
    'responsibilities': responsibilities,
  };

  factory Experience.fromJson(Map<String, dynamic> json) => Experience(
    id: json['id'], jobTitle: json['jobTitle'], company: json['company'],
    location: json['location'], startDate: DateTime.parse(json['startDate']),
    endDate: json['endDate'] != null ? DateTime.parse(json['endDate']) : null,
    isCurrently: json['isCurrently'],
    responsibilities: List<String>.from(json['responsibilities']),
  );
}