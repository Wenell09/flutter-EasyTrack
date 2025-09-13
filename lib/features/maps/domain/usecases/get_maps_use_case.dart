import 'package:flutter_easy_track/features/location/domain/entities/location_entity.dart';
import 'package:flutter_easy_track/features/maps/domain/repositories/maps_repository.dart';
import 'package:here_sdk/mapview.dart';

class GetMapsUseCase {
  final MapsRepository mapsRepository;
  GetMapsUseCase(this.mapsRepository);

  void execute(
    HereMapController hereMapController,
    LocationEntity locationEntity,
  ) {
    mapsRepository.onMapCreated(hereMapController, locationEntity);
  }
}
