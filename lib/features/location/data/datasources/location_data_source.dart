import 'package:flutter_easy_track/features/location/domain/entities/location_entity.dart';
import 'package:here_sdk/core.dart';
import 'package:here_sdk/mapview.dart';
import 'package:location/location.dart' as loc;

class LocationDataSource {
  loc.Location location = loc.Location();

  Future<LocationEntity> getLocation() async {
    try {
      bool serviceEnabled = await location.serviceEnabled();
      if (!serviceEnabled) {
        serviceEnabled = await location.requestService();
        if (!serviceEnabled) {
          return LocationEntity(latitude: 0, longitude: 0);
        }
      }
      loc.PermissionStatus permissionStatus = await location.hasPermission();
      if (permissionStatus == loc.PermissionStatus.denied) {
        permissionStatus = await location.requestPermission();
        if (permissionStatus != loc.PermissionStatus.granted) {
          return LocationEntity(latitude: 0, longitude: 0);
        }
      }
      await Future.delayed(Duration(seconds: 1));
      loc.LocationData? locationData = await location.getLocation();
      if (locationData.latitude == null || locationData.longitude == null) {
        return LocationEntity(latitude: 0, longitude: 0);
      }
      return LocationEntity(
        latitude: locationData.latitude!,
        longitude: locationData.longitude!,
      );
    } catch (e) {
      return LocationEntity(latitude: 0, longitude: 0);
    }
  }

  void getCurrentLocation(
    HereMapController heremapController,
    LocationEntity locationEntity,
  ) {
    heremapController.camera.lookAtPoint(
      GeoCoordinates(locationEntity.latitude, locationEntity.longitude),
    );
  }
}
