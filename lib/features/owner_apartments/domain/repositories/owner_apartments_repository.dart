import 'dart:io';
import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../entities/owner_apartment_entity.dart';

abstract class OwnerApartmentsRepository {
  Future<Either<Failure, List<OwnerApartmentEntity>>> getMyApartments();
  
  Future<Either<Failure, OwnerApartmentEntity>> createApartment({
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
  });
  
  Future<Either<Failure, OwnerApartmentEntity>> updateApartment({
    required int id,
    String? title,
    String? description,
    String? status,
    double? pricePerNight,
  });
  
  Future<Either<Failure, void>> deleteApartment(int id);
}