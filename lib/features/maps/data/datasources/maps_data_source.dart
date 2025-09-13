import 'package:flutter_easy_track/features/location/domain/entities/location_entity.dart';
import 'package:here_sdk/core.dart';
import 'package:here_sdk/mapview.dart';

class MapsDataSource {
  void onMapCreated(
    HereMapController heremapController,
    LocationEntity locationEntity,
  ) {
    heremapController.mapScene.loadSceneForMapScheme(MapScheme.normalDay, (
      error,
    ) {
      if (error != null) {
        return;
      }
    });
    double distanceToEarthInMeters = 8000;
    heremapController.camera.lookAtPointWithMeasure(
      GeoCoordinates(locationEntity.latitude, locationEntity.longitude),
      MapMeasure(MapMeasureKind.distanceInMeters, distanceToEarthInMeters),
    );
  }
}
