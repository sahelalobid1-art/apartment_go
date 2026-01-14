import 'package:dartz/dartz.dart';
import '../../../../core/connection/network_info.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failure.dart';
import '../../domain/repositories/apartment_params.dart';
import '../../domain/entities/apartment_entity.dart';
import '../../domain/repositories/apartments_repository.dart';
import '../datasources/apartments_remote_data_source.dart';

class ApartmentsRepositoryImpl implements ApartmentsRepository {
  final ApartmentsRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  ApartmentsRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<ApartmentEntity>>> getApartments(FilterApartmentsParams params) async {
    if (await networkInfo.isConnected) {
      try {
        final result = await remoteDataSource.getApartments(params);
        return Right(result);
      } on ServerException catch (e) {
        return Left(ServerFailure(errMessage: e.errorModel.errorMessage));
      }
    } else {
      return const Left(ServerFailure(errMessage: "لا يوجد اتصال بالإنترنت"));
    }
  }

  @override
  Future<Either<Failure, ApartmentEntity>> getApartmentDetails(int apartmentId) async {
    if (await networkInfo.isConnected) {
      try {
        final result = await remoteDataSource.getApartmentDetails(apartmentId);
        return Right(result);
      } on ServerException catch (e) {
        return Left(ServerFailure(errMessage: e.errorModel.errorMessage));
      }
    } else {
      return const Left(ServerFailure(errMessage: "لا يوجد اتصال بالإنترنت"));
    }
  }

  @override
  Future<Either<Failure, List<ApartmentEntity>>> getMyApartments() async {
    if (await networkInfo.isConnected) {
      try {
        final result = await remoteDataSource.getMyApartments();
        return Right(result);
      } on ServerException catch (e) {
        return Left(ServerFailure(errMessage: e.errorModel.errorMessage));
      }
    } else {
      return const Left(ServerFailure(errMessage: "لا يوجد اتصال بالإنترنت"));
    }
  }

  @override
  Future<Either<Failure, ApartmentEntity>> createApartment(CreateApartmentParams params) async {
    if (await networkInfo.isConnected) {
      try {
        final result = await remoteDataSource.createApartment(params);
        return Right(result);
      } on ServerException catch (e) {
        return Left(ServerFailure(errMessage: e.errorModel.errorMessage));
      }
    } else {
      return const Left(ServerFailure(errMessage: "لا يوجد اتصال بالإنترنت"));
    }
  }

  @override
  Future<Either<Failure, ApartmentEntity>> updateApartment(CreateApartmentParams params) async {
    if (await networkInfo.isConnected) {
      try {
        final result = await remoteDataSource.updateApartment(params);
        return Right(result);
      } on ServerException catch (e) {
        return Left(ServerFailure(errMessage: e.errorModel.errorMessage));
      }
    } else {
      return const Left(ServerFailure(errMessage: "لا يوجد اتصال بالإنترنت"));
    }
  }

  @override
  Future<Either<Failure, void>> deleteApartment(int apartmentId) async {
    if (await networkInfo.isConnected) {
      try {
        await remoteDataSource.deleteApartment(apartmentId);
        return const Right(null);
      } on ServerException catch (e) {
        return Left(ServerFailure(errMessage: e.errorModel.errorMessage));
      }
    } else {
      return const Left(ServerFailure(errMessage: "لا يوجد اتصال بالإنترنت"));
    }
  }
}
