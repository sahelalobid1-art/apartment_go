import 'package:dartz/dartz.dart';
import '../../../../core/params/params.dart';
import '../../../../core/errors/failure.dart';
import '../entities/user_entity.dart';

abstract class UserRepository {
  Future<Either<Failure, String>> sendOtp({
    required SendOtpParams params,
  });

  Future<Either<Failure, UserEntity>> login({
    required LoginParams params,
  });

  // === الدالة الجديدة ===
  Future<Either<Failure, UserEntity>> register({
    required RegisterParams params,
  });
}
