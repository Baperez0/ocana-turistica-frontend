import 'package:flutter/material.dart';
import 'route_names.dart';
import '../../presentation/pages/splash/splash_page.dart';
import '../../presentation/pages/auth/login_page.dart';
import '../../presentation/pages/auth/register_page.dart';
import '../../presentation/pages/home/home_page.dart';
import '../../presentation/pages/tourist_spots/tourist_spots_list_page.dart';
import '../../presentation/pages/tourist_spots/tourist_spot_detail_page.dart';
import '../../presentation/pages/map/map_page.dart';
import '../../presentation/pages/events/events_page.dart';
import '../../presentation/pages/profile/profile_page.dart';
import '../../presentation/pages/hotels/hotels_page.dart';
import '../../presentation/pages/restaurants/restaurants_page.dart';

class AppRouter {
  static const String splash = RouteNames.splash;
  static const String login = RouteNames.login;
  static const String register = RouteNames.register;
  static const String home = RouteNames.home;

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RouteNames.splash:
        return MaterialPageRoute(
          builder: (_) => const SplashPage(),
        );
      case RouteNames.login:
        return MaterialPageRoute(
          builder: (_) => const LoginPage(),
        );
      case RouteNames.register:
        return MaterialPageRoute(
          builder: (_) => const RegisterPage(),
        );
      case RouteNames.home:
        return MaterialPageRoute(
          builder: (_) => const HomePage(),
        );
      case RouteNames.spotDetail:
        return MaterialPageRoute(
          builder: (_) => const TouristSpotDetailPage(),
        );
      case RouteNames.map:
        return MaterialPageRoute(
          builder: (_) => const MapPage(),
        );
      case RouteNames.events:
        return MaterialPageRoute(
          builder: (_) => const EventsPage(),
        );
      case RouteNames.profile:
        return MaterialPageRoute(
          builder: (_) => const ProfilePage(),
        );
      case RouteNames.touristSpots:
        return MaterialPageRoute(
          builder: (_) => const TouristSpotsListPage(),
        );
      case RouteNames.hotels:
        return MaterialPageRoute(
          builder: (_) => const HotelsPage(),
        );
      case RouteNames.restaurants:
        return MaterialPageRoute(
          builder: (_) => const RestaurantsPage(),
        );
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
        );
    }
  }
}
