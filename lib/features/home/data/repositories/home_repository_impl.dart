import 'package:dartz/dartz.dart';

import '../../../../core/connection/network_info.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/domain/entities/amenity_entity.dart';
import '../../domain/entities/banner_entity.dart';
import '../../domain/entities/governorate_entity.dart';
import '../../domain/repositories/home_repository.dart';
import '../datasources/home_local_data_source.dart';
import '../datasources/home_remote_data_source.dart';

class HomeRepositoryImpl implements HomeRepository {
  final HomeRemoteDataSource remoteDataSource;
  final HomeLocalDataSource localDataSource;
  final NetworkInfo networkInfo;

  HomeRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<BannerEntity>>> getBanners() async {
    if (await networkInfo.isConnected) {
      try {
        final remoteBanners = await remoteDataSource.getBanners();
        // حفظ البيانات في الكاش للاستخدام لاحقاً
        await localDataSource.cacheBanners(remoteBanners);
        return Right(remoteBanners);
      } on ServerException catch (e) {
        return Left(ServerFailure(errMessage: e.errorModel.errorMessage));
      }
    } else {
      try {
        final localBanners = await localDataSource.getLastBanners();
        return Right(localBanners);
      } on CacheException catch (e) {
        return Left(CacheFailure(errMessage: e.errorMessage));
      }
    }
  }

  @override
  Future<Either<Failure, List<GovernorateEntity>>> getGovernorates() async {
    if (await networkInfo.isConnected) {
      try {
        final remoteGovernorates = await remoteDataSource.getGovernorates();
        await localDataSource.cacheGovernorates(remoteGovernorates);
        return Right(remoteGovernorates);
      } on ServerException catch (e) {
        return Left(ServerFailure(errMessage: e.errorModel.errorMessage));
      }
    } else {
      try {
        final localGovernorates = await localDataSource.getLastGovernorates();
        return Right(localGovernorates);
      } on CacheException catch (e) {
        return Left(CacheFailure(errMessage: e.errorMessage));
      }
    }
  }

  @override
  Future<Either<Failure, List<AmenityEntity>>> getAmenities() async {
    if (await networkInfo.isConnected) {
      try {
        final remoteAmenities = await remoteDataSource.getAmenities();
        await localDataSource.cacheAmenities(remoteAmenities);
        return Right(remoteAmenities);
      } on ServerException catch (e) {
        return Left(ServerFailure(errMessage: e.errorModel.errorMessage));
      }
    } else {
      try {
        final localAmenities = await localDataSource.getLastAmenities();
        return Right(localAmenities);
      } on CacheException catch (e) {
        return Left(CacheFailure(errMessage: e.errorMessage));
      }
    }
  }
}
