import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../entities/apartment_entity.dart';
import '../repositories/apartment_params.dart'; // استيراد ملف الباراميترات أعلاه

abstract class ApartmentsRepository {
  // === للمستأجر والجميع ===
  
  /// جلب قائمة الشقق مع إمكانية الفلترة
  Future<Either<Failure, List<ApartmentEntity>>> getApartments(FilterApartmentsParams params);

  /// جلب تفاصيل شقة محددة
  Future<Either<Failure, ApartmentEntity>> getApartmentDetails(int apartmentId);

  // === للمالك (Owner) ===

  /// جلب شقق المالك الحالي
  Future<Either<Failure, List<ApartmentEntity>>> getMyApartments();

  /// إضافة شقة جديدة
  Future<Either<Failure, ApartmentEntity>> createApartment(CreateApartmentParams params);

  /// تعديل شقة موجودة
  Future<Either<Failure, ApartmentEntity>> updateApartment(CreateApartmentParams params);

  /// حذف شقة
  Future<Either<Failure, void>> deleteApartment(int apartmentId);
}
