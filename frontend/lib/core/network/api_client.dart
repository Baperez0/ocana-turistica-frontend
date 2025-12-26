import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'api_client.g.dart';

@RestApi()
abstract class ApiClient {
  factory ApiClient(Dio dio, {String baseUrl}) = _ApiClient;

  // Auth
  @POST('/auth/login')
  Future<HttpResponse> login(@Body() Map<String, dynamic> body);

  @POST('/auth/register')
  Future<HttpResponse> register(@Body() Map<String, dynamic> body);

  @GET('/auth/me')
  Future<HttpResponse> getCurrentUser();

  // Tourist Spots
  @GET('/tourist-spots')
  Future<HttpResponse> getTouristSpots(
    @Query('page') int page,
    @Query('size') int size,
  );

  @GET('/tourist-spots/{id}')
  Future<HttpResponse> getTouristSpotById(@Path('id') int id);

  @GET('/tourist-spots/nearby')
  Future<HttpResponse> getNearbySpots(
    @Query('lat') double latitude,
    @Query('lng') double longitude,
    @Query('radius') double radius,
  );

  @GET('/tourist-spots/search')
  Future<HttpResponse> searchSpots(@Query('q') String query);

  // Reviews
  @GET('/tourist-spots/{id}/reviews')
  Future<HttpResponse> getReviews(
    @Path('id') int spotId,
    @Query('page') int page,
    @Query('size') int size,
  );

  @POST('/reviews')
  Future<HttpResponse> createReview(@Body() Map<String, dynamic> body);

  // Events
  @GET('/events')
  Future<HttpResponse> getEvents(
    @Query('page') int page,
    @Query('size') int size,
  );

  @GET('/events/upcoming')
  Future<HttpResponse> getUpcomingEvents();

  // Categories
  @GET('/categories')
  Future<HttpResponse> getCategories();

  // Favorites
  @GET('/users/favorites')
  Future<HttpResponse> getFavorites();

  @POST('/users/favorites/{id}')
  Future<HttpResponse> toggleFavorite(@Path('id') int spotId);
}
