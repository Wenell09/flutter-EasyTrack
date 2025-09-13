import 'package:flutter_easy_track/features/location/data/datasources/location_data_source.dart';
import 'package:flutter_easy_track/features/location/domain/entities/location_entity.dart';
import 'package:flutter_easy_track/features/location/domain/repositories/location_repository.dart';
import 'package:here_sdk/mapview.dart';

class LocationRepositoryImpl implements LocationRepository {
  final LocationDataSource locationDataSource;
  LocationRepositoryImpl(this.locationDataSource);
  @override
  Future<LocationEntity> getLocation() async {
    final locationEntity = await locationDataSource.getLocation();
    return locationEntity;
  }

  @override
  void getCurrentLocation(
    HereMapController heremapController,
    LocationEntity locationEntity,
  ) {
    locationDataSource.getCurrentLocation(heremapController, locationEntity);
  }
}
