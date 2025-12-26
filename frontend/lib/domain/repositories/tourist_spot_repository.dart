import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../entities/tourist_spot.dart';

abstract class TouristSpotRepository {
  Future<Either<Failure, List<TouristSpot>>> getTouristSpots({
    int page = 0,
    int size = 20,
  });

  Future<Either<Failure, TouristSpot>> getTouristSpotById(int id);

  Future<Either<Failure, List<TouristSpot>>> searchSpots(String query);

  Future<Either<Failure, List<TouristSpot>>> getNearbySpots({
    required double latitude,
    required double longitude,
    double radius = 5.0,
  });
}
