class Education {
  final String id, degree, institution, location, grade, description;
  final DateTime startDate;
  final DateTime? endDate;
  final bool isCurrently;

  Education({
    required this.id,
    required this.degree,
    required this.institution,
    required this.location,
    required this.startDate,
    this.endDate,
    required this.isCurrently,
    required this.grade,
    required this.description,
  });

  Map<String, dynamic> toJson() => {
    'id': id, 'degree': degree, 'institution': institution, 'location': location,
    'startDate': startDate.toIso8601String(),
    'endDate': endDate?.toIso8601String(),
    'isCurrently': isCurrently, 'grade': grade, 'description': description,
  };

  factory Education.fromJson(Map<String, dynamic> json) => Education(
    id: json['id'], degree: json['degree'], institution: json['institution'],
    location: json['location'], startDate: DateTime.parse(json['startDate']),
    endDate: json['endDate'] != null ? DateTime.parse(json['endDate']) : null,
    isCurrently: json['isCurrently'], grade: json['grade'],
    description: json['description'],
  );
}
