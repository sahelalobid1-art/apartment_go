import 'dart:io';
import 'package:dartz/dartz.dart';
import '../../../../../core/errors/failure.dart';
import '../../../auth/domain/entities/user_entity.dart';
import '../repositories/profile_repository.dart';

class UpdateProfileUseCase {
  final ProfileRepository repository;

  UpdateProfileUseCase({required this.repository});

  Future<Either<Failure, UserEntity>> call({
    String? firstName,
    String? lastName,
    File? profileImage,
  }) async {
    return await repository.updateProfile(
      firstName: firstName,
      lastName: lastName,
      profileImage: profileImage,
    );
  }
}