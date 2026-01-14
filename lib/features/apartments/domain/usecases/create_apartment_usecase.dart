import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../entities/apartment_entity.dart';
import '../repositories/apartments_repository.dart';
import '../repositories/apartment_params.dart';

class CreateApartmentUseCase {
  final ApartmentsRepository repository;

  CreateApartmentUseCase({required this.repository});

  Future<Either<Failure, ApartmentEntity>> call(CreateApartmentParams params) async {
    return await repository.createApartment(params);
  }
}
