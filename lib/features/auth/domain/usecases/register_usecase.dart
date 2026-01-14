import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/params/params.dart';
import '../entities/user_entity.dart';
import '../repositories/user_repository.dart';

class RegisterUseCase {
  final UserRepository repository;

  RegisterUseCase({required this.repository});

  Future<Either<Failure, UserEntity>> call(RegisterParams params) async {
    return await repository.register(params: params);
  }
}
