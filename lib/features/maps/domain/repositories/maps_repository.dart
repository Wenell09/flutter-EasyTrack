import 'package:flutter_easy_track/features/location/domain/entities/location_entity.dart';
import 'package:here_sdk/mapview.dart';

abstract class MapsRepository {
  void onMapCreated(
    HereMapController hereMapController,
    LocationEntity locationEntity,
  );
}
