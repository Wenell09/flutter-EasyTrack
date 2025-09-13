import 'package:flutter_easy_track/features/location/domain/entities/location_entity.dart';
import 'package:here_sdk/mapview.dart';

abstract class LocationRepository {
  Future<LocationEntity> getLocation();
  void getCurrentLocation(
    HereMapController heremapController,
    LocationEntity locationEntity,
  );
}
