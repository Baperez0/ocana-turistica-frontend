import '../../../core/network/api_client.dart';
import '../../../domain/entities/tourist_spot.dart';
import '../../models/tourist_spot_model.dart';

abstract class TouristSpotRemoteDataSource {
  Future<List<TouristSpot>> getTouristSpots({int page = 0, int size = 20});
  Future<TouristSpot> getTouristSpotById(int id);
  Future<List<TouristSpot>> searchSpots(String query);
  Future<List<TouristSpot>> getNearbySpots({
    required double latitude,
    required double longitude,
    double radius = 5.0,
  });
}

class TouristSpotRemoteDataSourceImpl implements TouristSpotRemoteDataSource {
  final ApiClient apiClient;

  TouristSpotRemoteDataSourceImpl(this.apiClient);

  @override
  Future<List<TouristSpot>> getTouristSpots({
    int page = 0,
    int size = 20,
  }) async {
    final response = await apiClient.getTouristSpots(page, size);
    final data = response.data as Map<String, dynamic>;
    final content = data['content'] as List;
    return content.map((json) => TouristSpotModel.fromJson(json)).toList();
  }

  @override
  Future<TouristSpot> getTouristSpotById(int id) async {
    final response = await apiClient.getTouristSpotById(id);
    final data = response.data as Map<String, dynamic>;
    return TouristSpotModel.fromJson(data);
  }

  @override
  Future<List<TouristSpot>> searchSpots(String query) async {
    final response = await apiClient.searchSpots(query);
    final data = response.data as List;
    return data.map((json) => TouristSpotModel.fromJson(json)).toList();
  }

  @override
  Future<List<TouristSpot>> getNearbySpots({
    required double latitude,
    required double longitude,
    double radius = 5.0,
  }) async {
    final response = await apiClient.getNearbySpots(latitude, longitude, radius);
    final data = response.data as List;
    return data.map((json) => TouristSpotModel.fromJson(json)).toList();
  }
}
