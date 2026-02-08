import '../../../../features/home/data/models/amenity_model.dart';
import '../../domain/entities/apartment_entity.dart';
import 'owner_model.dart';

class ApartmentModel extends ApartmentEntity {
  const ApartmentModel({
    required super.id,
    required super.title,
    required super.description,
    required super.pricePerNight,
    required super.location,
    required super.address,
    required super.bedrooms,
    required super.bathrooms,
    required super.area,
    required super.maxGuests,
    required super.images,
    required super.amenities,
    super.owner,
    super.rating,
    super.isFavorite,
  });

  factory ApartmentModel.fromJson(Map<String, dynamic> json) {
    return ApartmentModel(
      id: json['id'],
      title: json['title'] ?? "",
      description: json['description'] ?? "",
      
      pricePerNight: double.tryParse(json['price_per_night'].toString()) ?? 0.0,
      
      location: "${json['governorate'] ?? ''}, ${json['city'] ?? ''}",
      address: json['address'] ?? "",
      
      bedrooms: int.tryParse(json['bedrooms'].toString()) ?? 0,
      bathrooms: int.tryParse(json['bathrooms'].toString()) ?? 0,
      area: double.tryParse(json['area'].toString()) ?? 0.0,
      maxGuests: int.tryParse(json['max_guests'].toString()) ?? 0,
      
      images: json['images'] != null 
          ? List<String>.from(json['images']) 
          : [],
      
      amenities: json['amenities'] != null
          ? List.from((json['amenities'] as List).map((e) => AmenityModel.fromJson(e)))
          : [],
      
      // المالك
      owner: json['owner'] != null ? OwnerModel.fromJson(json['owner']) : null,
      
      rating: double.tryParse(json['rating'].toString()) ?? 0.0,
      isFavorite: json['is_favorite'] ?? false,
    );
  }
}
