import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/domain/entities/amenity_entity.dart';
import '../entities/banner_entity.dart';
import '../entities/governorate_entity.dart';

abstract class HomeRepository {
  Future<Either<Failure, List<BannerEntity>>> getBanners();
  Future<Either<Failure, List<GovernorateEntity>>> getGovernorates();
  Future<Either<Failure, List<AmenityEntity>>> getAmenities();
}
