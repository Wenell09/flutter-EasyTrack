import 'package:bloc/bloc.dart';
import 'package:flutter_easy_track/features/location/domain/entities/location_entity.dart';
import 'package:flutter_easy_track/features/maps/domain/usecases/get_maps_use_case.dart';
import 'package:here_sdk/mapview.dart';
part 'maps_event.dart';
part 'maps_state.dart';

class MapsBloc extends Bloc<MapsEvent, MapsState> {
  final GetMapsUseCase getMapsUseCase;
  MapsBloc(this.getMapsUseCase) : super(MapsState()) {
    on<GetMaps>((event, emit) {
      getMapsUseCase.execute(event.hereMapController, event.locationEntity);
      emit(MapsState());
    });
  }
}
