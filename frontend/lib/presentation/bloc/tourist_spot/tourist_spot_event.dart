import 'package:equatable/equatable.dart';

abstract class TouristSpotEvent extends Equatable {
  const TouristSpotEvent();

  @override
  List<Object?> get props => [];
}

class LoadTouristSpots extends TouristSpotEvent {
  final int page;

  const LoadTouristSpots({this.page = 0});

  @override
  List<Object?> get props => [page];
}

class SearchTouristSpots extends TouristSpotEvent {
  final String query;

  const SearchTouristSpots(this.query);

  @override
  List<Object?> get props => [query];
}

class LoadNearbySpots extends TouristSpotEvent {
  final double latitude;
  final double longitude;
  final double radius;

  const LoadNearbySpots({
    required this.latitude,
    required this.longitude,
    this.radius = 5.0,
  });

  @override
  List<Object?> get props => [latitude, longitude, radius];
}
