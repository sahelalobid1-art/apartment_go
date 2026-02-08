import 'dart:io';
import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../entities/owner_apartment_entity.dart';
import '../repositories/owner_apartments_repository.dart';

class CreateApartmentUseCase {
  final OwnerApartmentsRepository repository;

  CreateApartmentUseCase({required this.repository});

  Future<Either<Failure, OwnerApartmentEntity>> call({
    required String title,
    required String description,
    required String governorate,
    required String city,
    required String address,
    required double pricePerNight,
    required int bedrooms,
    required int bathrooms,
    required double area,
    required int maxGuests,
    required List<String> amenities,
    required List<File> images,
  }) async {
    return await repository.createApartment(
      title: title,
      description: description,
      governorate: governorate,
      city: city,
      address: address,
      pricePerNight: pricePerNight,
      bedrooms: bedrooms,
      bathrooms: bathrooms,
      area: area,
      maxGuests: maxGuests,
      amenities: amenities,
      images: images,
    );
  }
}