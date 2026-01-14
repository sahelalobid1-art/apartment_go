import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../entities/apartment_entity.dart';
import '../repositories/apartments_repository.dart';

class GetMyApartmentsUseCase {
  final ApartmentsRepository repository;

  GetMyApartmentsUseCase({required this.repository});

  Future<Either<Failure, List<ApartmentEntity>>> call() async {
    return await repository.getMyApartments();
  }
}
