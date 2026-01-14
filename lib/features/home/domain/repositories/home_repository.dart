import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/domain/entities/amenity_entity.dart';
import '../entities/banner_entity.dart';
import '../entities/governorate_entity.dart';

abstract class HomeRepository {
  // جلب البنرات الإعلانية
  Future<Either<Failure, List<BannerEntity>>> getBanners();

  // جلب المحافظات (للفلترة السريعة)
  Future<Either<Failure, List<GovernorateEntity>>> getGovernorates();

  // جلب المرافق (للفلترة المتقدمة)
  Future<Either<Failure, List<AmenityEntity>>> getAmenities();
}
