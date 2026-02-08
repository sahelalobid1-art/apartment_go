import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../repositories/owner_apartments_repository.dart';

class DeleteApartmentUseCase {
  final OwnerApartmentsRepository repository;

  DeleteApartmentUseCase({required this.repository});

  Future<Either<Failure, void>> call(int id) async {
    return await repository.deleteApartment(id);
  }
}