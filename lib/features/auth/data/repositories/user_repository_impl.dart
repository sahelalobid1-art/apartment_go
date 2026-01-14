import 'package:dartz/dartz.dart';

import '../../../../core/connection/network_info.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/params/params.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/user_repository.dart';
import '../datasources/user_local_data_source.dart';
import '../datasources/user_remote_data_source.dart';

class UserRepositoryImpl implements UserRepository {
  final NetworkInfo networkInfo;
  final UserRemoteDataSource remoteDataSource;
  final UserLocalDataSource localDataSource;

  UserRepositoryImpl({
    required this.networkInfo,
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, String>> sendOtp({required SendOtpParams params}) async {
    if (await networkInfo.isConnected) {
      try {
        final response = await remoteDataSource.sendOtp(params);
        return Right(response);
      } on ServerException catch (e) {
        return Left(ServerFailure(errMessage: e.errorModel.errorMessage));
      }
    } else {
      return const Left(ServerFailure(errMessage: "لا يوجد اتصال بالإنترنت"));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> login({required LoginParams params}) async {
    return await _authenticate(() {
      return remoteDataSource.login(params);
    });
  }

  @override
  Future<Either<Failure, UserEntity>> register({required RegisterParams params}) async {
    return await _authenticate(() {
      return remoteDataSource.register(params);
    });
  }

  /// دالة خاصة (Helper Method) لتقليل تكرار الكود في عمليتي Login و Register
  /// بما أن العمليتين تقومان بنفس الخطوات: (تحقق نت -> طلب API -> حفظ توكن -> إرجاع نتيجة)
  Future<Either<Failure, UserEntity>> _authenticate(
    Future<UserEntity> Function() authRequest,
  ) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteUser = await authRequest();
        
        // حفظ التوكن فقط (حسب اختيارك للخيار الأول)
        await localDataSource.cacheUserAccessToken(remoteUser.token);
        
        return Right(remoteUser);
      } on ServerException catch (e) {
        return Left(ServerFailure(errMessage: e.errorModel.errorMessage));
      } on CacheException catch (e) {
        // فشل في الحفظ المحلي (نعتبر العملية ناجحة للمستخدم ولكن نعلمه بوجود مشكلة تقنية بسيطة
        // أو يمكن اعتبارها فشلاً كاملاً حسب سياسة التطبيق. هنا سأعيد الفشل.)
        return Left(CacheFailure(errMessage: e.errorMessage));
      }
    } else {
      return const Left(ServerFailure(errMessage: "لا يوجد اتصال بالإنترنت"));
    }
  }
}
