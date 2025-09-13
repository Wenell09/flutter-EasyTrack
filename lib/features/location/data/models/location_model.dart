import 'package:flutter_easy_track/features/location/domain/entities/location_entity.dart';

class LocationModel {
  final double latitude;
  final double longitude;

  LocationModel({required this.latitude, required this.longitude});

  LocationEntity toEntity() {
    return LocationEntity(latitude: latitude, longitude: longitude);
  }
}
