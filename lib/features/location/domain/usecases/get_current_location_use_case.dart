import 'package:flutter_easy_track/features/location/domain/entities/location_entity.dart';
import 'package:flutter_easy_track/features/location/domain/repositories/location_repository.dart';
import 'package:here_sdk/mapview.dart';

class GetCurrentLocationUseCase {
  final LocationRepository locationRepository;
  GetCurrentLocationUseCase(this.locationRepository);

  void execute(
    HereMapController heremapController,
    LocationEntity locationEntity,
  ) {
    locationRepository.getCurrentLocation(heremapController, locationEntity);
  }
}
