class ScanResult {
  final int? id;
  final String nameEn;
  final String nameAr;
  final String nameFr;
  final String confidence;
  final String functionDesc;
  final List<String> fitsVehicles;
  final String estimatedLifespan;
  final String imagePath;
  final DateTime createdAt;

  ScanResult({
    this.id,
    required this.nameEn,
    required this.nameAr,
    required this.nameFr,
    required this.confidence,
    required this.functionDesc,
    required this.fitsVehicles,
    required this.estimatedLifespan,
    required this.imagePath,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  /// Get localized name
  String getName(String locale) {
    switch (locale) {
      case 'ar':
        return nameAr;
      case 'fr':
        return nameFr;
      default:
        return nameEn;
    }
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name_en': nameEn,
      'name_ar': nameAr,
      'name_fr': nameFr,
      'confidence': confidence,
      'function_desc': functionDesc,
      'fits_vehicles': fitsVehicles.join('|||'),
      'estimated_lifespan': estimatedLifespan,
      'image_path': imagePath,
      'created_at': createdAt.toIso8601String(),
    };
  }

  factory ScanResult.fromMap(Map<String, dynamic> map) {
    return ScanResult(
      id: map['id'] as int?,
      nameEn: map['name_en'] as String? ?? '',
      nameAr: map['name_ar'] as String? ?? '',
      nameFr: map['name_fr'] as String? ?? '',
      confidence: map['confidence'] as String? ?? 'low',
      functionDesc: map['function_desc'] as String? ?? '',
      fitsVehicles: (map['fits_vehicles'] as String? ?? '')
          .split('|||')
          .where((s) => s.isNotEmpty)
          .toList(),
      estimatedLifespan: map['estimated_lifespan'] as String? ?? '',
      imagePath: map['image_path'] as String? ?? '',
      createdAt: DateTime.tryParse(map['created_at'] as String? ?? '') ?? DateTime.now(),
    );
  }

  factory ScanResult.fromJson(Map<String, dynamic> json, String imagePath) {
    return ScanResult(
      nameEn: json['name_en'] as String? ?? 'Unknown Part',
      nameAr: json['name_ar'] as String? ?? 'قطعة غير معروفة',
      nameFr: json['name_fr'] as String? ?? 'Pièce inconnue',
      confidence: json['confidence'] as String? ?? 'low',
      functionDesc: json['function'] as String? ?? json['function_desc'] as String? ?? '',
      fitsVehicles: (json['fits_vehicles'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
      estimatedLifespan: json['estimated_lifespan'] as String? ?? '',
      imagePath: imagePath,
    );
  }
}
