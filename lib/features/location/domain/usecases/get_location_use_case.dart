import 'package:flutter_easy_track/features/location/data/models/location_model.dart';
import 'package:flutter_easy_track/features/location/domain/entities/location_entity.dart';
import 'package:flutter_easy_track/features/location/domain/repositories/location_repository.dart';

class GetLocationUseCase {
  final LocationRepository locationRepository;
  GetLocationUseCase(this.locationRepository);

  Future<LocationEntity> execute() async {
    final locationEntity = await locationRepository.getLocation();
    return LocationModel(
      latitude: locationEntity.latitude,
      longitude: locationEntity.longitude,
    ).toEntity();
  }
}
