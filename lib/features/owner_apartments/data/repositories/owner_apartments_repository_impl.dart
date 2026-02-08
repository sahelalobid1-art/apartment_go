import 'dart:io';
import 'package:dartz/dartz.dart';
import '../../../../core/connection/network_info.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failure.dart';
import '../../domain/entities/owner_apartment_entity.dart';
import '../../domain/repositories/owner_apartments_repository.dart';
import '../datasources/owner_apartments_remote_data_source.dart';

class OwnerApartmentsRepositoryImpl implements OwnerApartmentsRepository {
  final OwnerApartmentsRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  OwnerApartmentsRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<OwnerApartmentEntity>>> getMyApartments() async {
    if (await networkInfo.isConnected) {
      try {
        final apartments = await remoteDataSource.getMyApartments();
        return Right(apartments);
      } catch (e) {
        return Left(ServerFailure(errMessage: e.toString()));
      }
    } else {
      return const Left(ServerFailure(errMessage: "لا يوجد اتصال بالإنترنت"));
    }
  }

  @override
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
  }) async {
    if (await networkInfo.isConnected) {
      try {
        final apartment = await remoteDataSource.createApartment(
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
        return Right(apartment);
      } catch (e) {
        return Left(ServerFailure(errMessage: e.toString()));
      }
    } else {
      return const Left(ServerFailure(errMessage: "لا يوجد اتصال بالإنترنت"));
    }
  }

  @override
  Future<Either<Failure, OwnerApartmentEntity>> updateApartment({
    required int id,
    String? title,
    String? description,
    String? status,
    double? pricePerNight,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        final apartment = await remoteDataSource.updateApartment(
          id: id,
          title: title,
          description: description,
          status: status,
          pricePerNight: pricePerNight,
        );
        return Right(apartment);
      } catch (e) {
        return Left(ServerFailure(errMessage: e.toString()));
      }
    } else {
      return const Left(ServerFailure(errMessage: "لا يوجد اتصال بالإنترنت"));
    }
  }

  @override
  Future<Either<Failure, void>> deleteApartment(int id) async {
    if (await networkInfo.isConnected) {
      try {
        await remoteDataSource.deleteApartment(id);
        return const Right(null);
      } catch (e) {
        return Left(ServerFailure(errMessage: e.toString()));
      }
    } else {
      return const Left(ServerFailure(errMessage: "لا يوجد اتصال بالإنترنت"));
    }
  }
}
