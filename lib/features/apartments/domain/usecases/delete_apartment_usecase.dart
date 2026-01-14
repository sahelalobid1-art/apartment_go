import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../repositories/apartments_repository.dart';

class DeleteApartmentUseCase {
  final ApartmentsRepository repository;

  DeleteApartmentUseCase({required this.repository});

  Future<Either<Failure, void>> call(int apartmentId) async {
    return await repository.deleteApartment(apartmentId);
  }
}
