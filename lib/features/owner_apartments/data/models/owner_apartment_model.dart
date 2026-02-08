import '../../domain/entities/owner_apartment_entity.dart';

class OwnerApartmentModel extends OwnerApartmentEntity {
  const OwnerApartmentModel({
    required super.id,
    required super.title,
    required super.description,
    required super.governorate,
    required super.city,
    required super.address,
    required super.pricePerNight,
    required super.bedrooms,
    required super.bathrooms,
    required super.area,
    required super.maxGuests,
    required super.status,
    required super.images,
    required super.amenities,
    super.createdAt,
  });

  factory OwnerApartmentModel.fromJson(Map<String, dynamic> json) {
    return OwnerApartmentModel(
      id: int.tryParse(json['id'].toString()) ?? 0,
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      governorate: json['governorate'] ?? '',
      city: json['city'] ?? '',
      address: json['address'] ?? '',
      pricePerNight: double.tryParse(json['price_per_night'].toString()) ?? 0.0,
      bedrooms: int.tryParse(json['bedrooms'].toString()) ?? 0,
      bathrooms: int.tryParse(json['bathrooms'].toString()) ?? 0,
      area: double.tryParse(json['area'].toString()) ?? 0.0,
      maxGuests: int.tryParse(json['max_guests'].toString()) ?? 0,
      status: json['status'] ?? 'available',
      images: json['images'] != null && json['images'] is List
          ? List<String>.from(
              (json['images'] as List).map((img) {
                if (img is Map && img.containsKey('url')) {
                  return img['url']?.toString() ?? '';
                }
                return img.toString();
              }),
            )
          : [],
      amenities: json['amenities'] != null && json['amenities'] is List
          ? List<String>.from(
              (json['amenities'] as List).map((a) {
                if (a is Map && a.containsKey('name')) {
                  return a['name']?.toString() ?? '';
                }
                return a.toString();
              }),
            )
          : [],
      createdAt: json['created_at']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'governorate': governorate,
      'city': city,
      'address': address,
      'price_per_night': pricePerNight,
      'bedrooms': bedrooms,
      'bathrooms': bathrooms,
      'area': area,
      'max_guests': maxGuests,
      'status': status,
      'images': images,
      'amenities': amenities,
    };
  }
}
