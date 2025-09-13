import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easy_track/features/location/domain/entities/location_entity.dart';
import 'package:flutter_easy_track/features/location/domain/usecases/get_current_location_use_case.dart';
import 'package:flutter_easy_track/features/location/domain/usecases/get_location_use_case.dart';
import 'package:here_sdk/mapview.dart';
part 'location_event.dart';
part 'location_state.dart';

class LocationBloc extends Bloc<LocationEvent, LocationState> {
  final GetLocationUseCase getLocationUseCase;
  final GetCurrentLocationUseCase getCurrentLocationUseCase;
  LocationBloc(this.getLocationUseCase, this.getCurrentLocationUseCase)
    : super(
        LocationState(
          locationEntity: LocationEntity(latitude: 0, longitude: 0),
        ),
      ) {
    on<GetLocation>((event, emit) async {
      final locationData = await getLocationUseCase.execute();
      emit(
        LocationState(
          locationEntity: LocationEntity(
            latitude: locationData.latitude,
            longitude: locationData.longitude,
          ),
        ),
      );
      debugPrint(
        "hasil location:${locationData.latitude} ${locationData.longitude}",
      );
    });

    on<GetCurrentLocation>((event, emit) {
      getCurrentLocationUseCase.execute(
        event.hereMapController,
        event.locationEntity,
      );
      emit(
        LocationState(
          locationEntity: LocationEntity(
            latitude: event.locationEntity.latitude,
            longitude: event.locationEntity.longitude,
          ),
        ),
      );
      debugPrint(
        "hasil current location:${event.locationEntity.latitude} ${event.locationEntity.longitude}",
      );
    });
  }
}
