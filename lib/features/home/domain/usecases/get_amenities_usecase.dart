import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/domain/entities/amenity_entity.dart';
import '../repositories/home_repository.dart';

class GetAmenitiesUseCase {
  final HomeRepository repository;

  GetAmenitiesUseCase({required this.repository});

  Future<Either<Failure, List<AmenityEntity>>> call() async {
    return await repository.getAmenities();
  }
}
