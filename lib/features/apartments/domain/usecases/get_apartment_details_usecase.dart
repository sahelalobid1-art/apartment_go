import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../entities/apartment_entity.dart';
import '../repositories/apartments_repository.dart';

class GetApartmentDetailsUseCase {
  final ApartmentsRepository repository;

  GetApartmentDetailsUseCase({required this.repository});
  Future<Either<Failure, ApartmentEntity>> call(int apartmentId) async {
    return await repository.getApartmentDetails(apartmentId);
  }
}
