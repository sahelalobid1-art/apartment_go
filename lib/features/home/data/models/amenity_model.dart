import '../../../../core/domain/entities/amenity_entity.dart';

class AmenityModel extends AmenityEntity {
  const AmenityModel({
    required super.id,
    required super.name,
    super.iconUrl,
  });

  factory AmenityModel.fromJson(Map<String, dynamic> json) {
    String? iconPath = json['icon'] ?? json['image'];
    
    // تصحيح الرابط
    if (iconPath != null && !iconPath.startsWith('http')) {
      String baseUrl = "http://10.0.2.2:8000";
      if (iconPath.startsWith('/')) {
        iconPath = iconPath.substring(1);
      }
      iconPath = "$baseUrl/$iconPath";
    }

    return AmenityModel(
      id: json['id'],
      name: json['name'],
      iconUrl: iconPath,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'icon': iconUrl,
    };
  }
}
