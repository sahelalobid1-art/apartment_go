import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../entities/apartment_entity.dart';
import '../repositories/apartment_params.dart';

abstract class ApartmentsRepository {
  
  Future<Either<Failure, List<ApartmentEntity>>> getApartments(FilterApartmentsParams params);
  Future<Either<Failure, ApartmentEntity>> getApartmentDetails(int apartmentId);
  Future<Either<Failure, List<ApartmentEntity>>> getMyApartments();
  Future<Either<Failure, ApartmentEntity>> createApartment(CreateApartmentParams params);
  Future<Either<Failure, ApartmentEntity>> updateApartment(CreateApartmentParams params);
  Future<Either<Failure, void>> deleteApartment(int apartmentId);
}
