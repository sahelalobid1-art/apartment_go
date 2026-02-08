import '../../domain/entities/owner_entity.dart';

class OwnerModel extends OwnerEntity {
  const OwnerModel({
    required super.id,
    required super.name,
    super.phone,
    super.imageUrl,
  });

  factory OwnerModel.fromJson(Map<String, dynamic> json) {
    return OwnerModel(
      id: json['id'],
      name: json['full_name'] ?? "${json['first_name']} ${json['last_name']}",
      phone: json['phone'],
      
      imageUrl: json['profile_image'], 
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'phone': phone,
      'profile_image': imageUrl,
    };
  }
}
