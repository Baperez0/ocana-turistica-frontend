import 'package:dartz/dartz.dart';
import '../../core/errors/exceptions.dart';
import '../../core/errors/failures.dart';
import '../../core/network/network_info.dart';
import '../../domain/entities/tourist_spot.dart';
import '../../domain/repositories/tourist_spot_repository.dart';
import '../datasources/remote/tourist_spot_remote_datasource.dart';

class TouristSpotRepositoryImpl implements TouristSpotRepository {
  final TouristSpotRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  TouristSpotRepositoryImpl(this.remoteDataSource, this.networkInfo);

  @override
  Future<Either<Failure, List<TouristSpot>>> getTouristSpots({
    int page = 0,
    int size = 20,
  }) async {
    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure());
    }

    try {
      final spots = await remoteDataSource.getTouristSpots(
        page: page,
        size: size,
      );
      return Right(spots);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, TouristSpot>> getTouristSpotById(int id) async {
    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure());
    }

    try {
      final spot = await remoteDataSource.getTouristSpotById(id);
      return Right(spot);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, List<TouristSpot>>> searchSpots(String query) async {
    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure());
    }

    try {
      final spots = await remoteDataSource.searchSpots(query);
      return Right(spots);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, List<TouristSpot>>> getNearbySpots({
    required double latitude,
    required double longitude,
    double radius = 5.0,
  }) async {
    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure());
    }

    try {
      final spots = await remoteDataSource.getNearbySpots(
        latitude: latitude,
        longitude: longitude,
        radius: radius,
      );
      return Right(spots);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }
}
