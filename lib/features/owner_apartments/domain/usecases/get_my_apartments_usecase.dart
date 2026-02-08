import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../entities/owner_apartment_entity.dart';
import '../repositories/owner_apartments_repository.dart';

class GetMyApartmentsUseCase {
  final OwnerApartmentsRepository repository;

  GetMyApartmentsUseCase({required this.repository});

  Future<Either<Failure, List<OwnerApartmentEntity>>> call() async {
    return await repository.getMyApartments();
  }
}