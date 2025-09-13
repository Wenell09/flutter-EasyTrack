part of 'location_bloc.dart';

class LocationEvent {}

class GetLocation extends LocationEvent {}

class GetCurrentLocation extends LocationEvent {
  HereMapController hereMapController;
  LocationEntity locationEntity;
  GetCurrentLocation({
    required this.hereMapController,
    required this.locationEntity,
  });
}
