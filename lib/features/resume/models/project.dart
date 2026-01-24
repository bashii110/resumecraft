class Project {
  final String id;
  final String title;
  final String description;
  final List<String> technologies;
  final String link;
  final DateTime? startDate;
  final DateTime? endDate;

  Project({
    required this.id,
    required this.title,
    required this.description,
    required this.technologies,
    required this.link,
    this.startDate,
    this.endDate,
  });

  // ✅ Add copyWith method
  Project copyWith({
    String? id,
    String? title,
    String? description,
    List<String>? technologies,
    String? link,
    DateTime? startDate,
    DateTime? endDate,
  }) {
    return Project(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      technologies: technologies ?? this.technologies,
      link: link ?? this.link,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'description': description,
    'technologies': technologies,
    'link': link,
    'startDate': startDate?.toIso8601String(),
    'endDate': endDate?.toIso8601String(),
  };

  factory Project.fromJson(Map<String, dynamic> json) => Project(
    id: json['id'],
    title: json['title'],
    description: json['description'],
    technologies: List<String>.from(json['technologies']),
    link: json['link'],
    startDate: json['startDate'] != null
        ? DateTime.parse(json['startDate'])
        : null,
    endDate: json['endDate'] != null
        ? DateTime.parse(json['endDate'])
        : null,
  );
}
