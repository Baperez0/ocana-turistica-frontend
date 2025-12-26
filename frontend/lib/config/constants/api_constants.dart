class ApiConstants {
  // Base URLs
  static const String baseUrl = 'http://localhost:8080/api/v1';
  static const String baseUrlProd = 'https://api.ocanaturistica.com/api/v1';

  // Endpoints
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String currentUser = '/auth/me';

  static const String touristSpots = '/tourist-spots';
  static const String touristSpotDetail = '/tourist-spots/{id}';
  static const String nearbySpots = '/tourist-spots/nearby';
  static const String searchSpots = '/tourist-spots/search';

  static const String reviews = '/reviews';
  static const String spotReviews = '/tourist-spots/{id}/reviews';

  static const String events = '/events';
  static const String upcomingEvents = '/events/upcoming';

  static const String categories = '/categories';

  static const String favorites = '/users/favorites';
  static const String toggleFavorite = '/users/favorites/{id}';

  // Timeouts
  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
}
