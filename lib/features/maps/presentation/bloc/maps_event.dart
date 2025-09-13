part of 'maps_bloc.dart';

class MapsEvent {}

final class GetMaps extends MapsEvent {
  LocationEntity locationEntity;
  HereMapController hereMapController;
  GetMaps({required this.hereMapController, required this.locationEntity});
}
