import 'package:equatable/equatable.dart';

class OwnerApartmentEntity extends Equatable {
  final int id;
  final String title;
  final String description;
  final String governorate;
  final String city;
  final String address;
  final double pricePerNight;
  final int bedrooms;
  final int bathrooms;
  final double area;
  final int maxGuests;
  final String status;
  final List<String> images;
  final List<String> amenities;
  final String? createdAt;

  const OwnerApartmentEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.governorate,
    required this.city,
    required this.address,
    required this.pricePerNight,
    required this.bedrooms,
    required this.bathrooms,
    required this.area,
    required this.maxGuests,
    required this.status,
    required this.images,
    required this.amenities,
    this.createdAt,
  });

  @override
  List<Object?> get props => [
        id,
        title,
        description,
        governorate,
        city,
        address,
        pricePerNight,
        bedrooms,
        bathrooms,
        area,
        maxGuests,
        status,
        images,
        amenities,
        createdAt,
      ];
}