class ResumeStyle {
  final String template, fontFamily;
  final double fontSize, spacing;
  final int primaryColor, accentColor;

  ResumeStyle({
    required this.template,
    required this.fontFamily,
    required this.fontSize,
    required this.primaryColor,
    required this.accentColor,
    required this.spacing,
  });

  factory ResumeStyle.defaultStyle() => ResumeStyle(
    template: 'minimal',
    fontFamily: 'Roboto',
    fontSize: 11.0,
    primaryColor: 0xFF1F2937,
    accentColor: 0xFF6366F1,
    spacing: 1.0,
  );

  Map<String, dynamic> toJson() => {
    'template': template, 'fontFamily': fontFamily, 'fontSize': fontSize,
    'primaryColor': primaryColor, 'accentColor': accentColor, 'spacing': spacing,
  };

  factory ResumeStyle.fromJson(Map<String, dynamic> json) => ResumeStyle(
    template: json['template'], fontFamily: json['fontFamily'],
    fontSize: json['fontSize'], primaryColor: json['primaryColor'],
    accentColor: json['accentColor'], spacing: json['spacing'],
  );

  ResumeStyle copyWith({
    String? template, String? fontFamily, double? fontSize,
    int? primaryColor, int? accentColor, double? spacing,
  }) => ResumeStyle(
    template: template ?? this.template,
    fontFamily: fontFamily ?? this.fontFamily,
    fontSize: fontSize ?? this.fontSize,
    primaryColor: primaryColor ?? this.primaryColor,
    accentColor: accentColor ?? this.accentColor,
    spacing: spacing ?? this.spacing,
  );
}