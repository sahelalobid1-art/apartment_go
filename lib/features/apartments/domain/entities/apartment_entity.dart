import 'package:equatable/equatable.dart';
import '../../../../core/domain/entities/amenity_entity.dart';
import 'owner_entity.dart';

class ApartmentEntity extends Equatable {
  final int id;
  final String title;
  final String description;
  final double pricePerNight;
  final String location;
  final String address;
  
  final int bedrooms;
  final int bathrooms;
  final double area;
  final int maxGuests;
  
  final List<String> images;
  final List<AmenityEntity> amenities;
  
  final OwnerEntity? owner;
  final double rating;
  final bool isFavorite;

  const ApartmentEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.pricePerNight,
    required this.location,
    required this.address,
    required this.bedrooms,
    required this.bathrooms,
    required this.area,
    required this.maxGuests,
    required this.images,
    required this.amenities,
    this.owner,
    this.rating = 0.0,
    this.isFavorite = false,
  });

  @override
  List<Object?> get props => [
        id,
        title,
        description,
        pricePerNight,
        location,
        address,
        bedrooms,
        bathrooms,
        area,
        maxGuests,
        images,
        amenities,
        owner,
        rating,
        isFavorite,
      ];
}
