import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../entities/apartment_entity.dart';
import '../repositories/apartment_params.dart';
import '../repositories/apartments_repository.dart';

class GetApartmentsUseCase {
  final ApartmentsRepository repository;

  GetApartmentsUseCase({required this.repository});

  Future<Either<Failure, List<ApartmentEntity>>> call(FilterApartmentsParams params) async {
    return await repository.getApartments(params);
  }
}
