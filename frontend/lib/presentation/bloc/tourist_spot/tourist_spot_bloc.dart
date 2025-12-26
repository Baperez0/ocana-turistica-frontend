import 'package:flutter_bloc/flutter_bloc.dart';
import 'tourist_spot_event.dart';
import 'tourist_spot_state.dart';
import '../../../domain/usecases/tourist_spots/get_tourist_spots.dart';

class TouristSpotBloc extends Bloc<TouristSpotEvent, TouristSpotState> {
  final GetTouristSpots getTouristSpots;

  TouristSpotBloc({
    required this.getTouristSpots,
  }) : super(TouristSpotInitial()) {
    on<LoadTouristSpots>(_onLoadTouristSpots);
    on<SearchTouristSpots>(_onSearchTouristSpots);
    on<LoadNearbySpots>(_onLoadNearbySpots);
  }

  Future<void> _onLoadTouristSpots(
    LoadTouristSpots event,
    Emitter<TouristSpotState> emit,
  ) async {
    emit(TouristSpotLoading());

    final result = await getTouristSpots(GetTouristSpotsParams(
      page: event.page,
    ));

    result.fold(
      (failure) => emit(TouristSpotError(failure.message)),
      (spots) => emit(TouristSpotLoaded(spots: spots)),
    );
  }

  Future<void> _onSearchTouristSpots(
    SearchTouristSpots event,
    Emitter<TouristSpotState> emit,
  ) async {
    emit(TouristSpotLoading());
    // TODO: Implement search
    emit(const TouristSpotLoaded(spots: []));
  }

  Future<void> _onLoadNearbySpots(
    LoadNearbySpots event,
    Emitter<TouristSpotState> emit,
  ) async {
    emit(TouristSpotLoading());
    // TODO: Implement nearby spots
    emit(const TouristSpotLoaded(spots: []));
  }
}
