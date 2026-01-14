import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../entities/governorate_entity.dart';
import '../repositories/home_repository.dart';

class GetGovernoratesUseCase {
  final HomeRepository repository;

  GetGovernoratesUseCase({required this.repository});

  Future<Either<Failure, List<GovernorateEntity>>> call() async {
    return await repository.getGovernorates();
  }
}
