import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../repositories/apartment_params.dart';
import '../entities/apartment_entity.dart';
import '../repositories/apartments_repository.dart';

class UpdateApartmentUseCase {
  final ApartmentsRepository repository;

  UpdateApartmentUseCase({required this.repository});

  Future<Either<Failure, ApartmentEntity>> call(CreateApartmentParams params) async {
    return await repository.updateApartment(params);
  }
}
