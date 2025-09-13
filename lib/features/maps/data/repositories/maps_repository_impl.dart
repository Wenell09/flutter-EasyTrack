import 'package:flutter_easy_track/features/location/domain/entities/location_entity.dart';
import 'package:flutter_easy_track/features/maps/data/datasources/maps_data_source.dart';
import 'package:flutter_easy_track/features/maps/domain/repositories/maps_repository.dart';
import 'package:here_sdk/mapview.dart';

class MapsRepositoryImpl implements MapsRepository {
  final MapsDataSource mapsDataSource;

  MapsRepositoryImpl(this.mapsDataSource);
  @override
  void onMapCreated(
    HereMapController heremapController,
    LocationEntity locationEntity,
  ) {
    mapsDataSource.onMapCreated(heremapController, locationEntity);
  }
}
