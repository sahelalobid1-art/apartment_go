import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../entities/owner_apartment_entity.dart';
import '../repositories/owner_apartments_repository.dart';

class UpdateApartmentUseCase {
  final OwnerApartmentsRepository repository;

  UpdateApartmentUseCase({required this.repository});

  Future<Either<Failure, OwnerApartmentEntity>> call({
    required int id,
    String? title,
    String? description,
    String? status,
    double? pricePerNight,
  }) async {
    return await repository.updateApartment(
      id: id,
      title: title,
      description: description,
      status: status,
      pricePerNight: pricePerNight,
    );
  }
}