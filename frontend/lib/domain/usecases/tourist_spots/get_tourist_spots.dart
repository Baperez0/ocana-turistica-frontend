import 'package:dartz/dartz.dart';
import '../../../core/errors/failures.dart';
import '../../entities/tourist_spot.dart';
import '../../repositories/tourist_spot_repository.dart';

class GetTouristSpots {
  final TouristSpotRepository repository;

  GetTouristSpots(this.repository);

  Future<Either<Failure, List<TouristSpot>>> call(
    GetTouristSpotsParams params,
  ) async {
    return await repository.getTouristSpots(
      page: params.page,
      size: params.size,
    );
  }
}

class GetTouristSpotsParams {
  final int page;
  final int size;

  GetTouristSpotsParams({
    this.page = 0,
    this.size = 20,
  });
}
