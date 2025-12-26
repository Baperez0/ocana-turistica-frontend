import 'package:equatable/equatable.dart';
import '../../../domain/entities/tourist_spot.dart';

abstract class TouristSpotState extends Equatable {
  const TouristSpotState();

  @override
  List<Object?> get props => [];
}

class TouristSpotInitial extends TouristSpotState {}

class TouristSpotLoading extends TouristSpotState {}

class TouristSpotLoaded extends TouristSpotState {
  final List<TouristSpot> spots;
  final bool hasMore;

  const TouristSpotLoaded({
    required this.spots,
    this.hasMore = true,
  });

  @override
  List<Object?> get props => [spots, hasMore];
}

class TouristSpotError extends TouristSpotState {
  final String message;

  const TouristSpotError(this.message);

  @override
  List<Object?> get props => [message];
}
