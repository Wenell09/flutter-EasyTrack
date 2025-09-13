import 'package:bloc/bloc.dart';
import 'package:flutter_easy_track/features/userLocation/domain/entities/user_locations_entity.dart';
import 'package:flutter_easy_track/features/userLocation/domain/usecases/get_all_users_location_marker_live_use_case.dart';
import 'package:flutter_easy_track/features/userLocation/domain/usecases/get_start_listening_location_use_case.dart';
import 'package:here_sdk/mapview.dart';
part 'user_marker_event.dart';
part 'user_marker_state.dart';

class UserMarkerBloc extends Bloc<UserMarkerEvent, UserMarkerState> {
  final GetStartListeningLocationUseCase getStartListeningLocationUseCase;
  final GetAllUsersLocationMarkerLiveUseCase
  getAllUsersLocationMarkerLiveUseCase;
  UserMarkerBloc(
    this.getStartListeningLocationUseCase,
    this.getAllUsersLocationMarkerLiveUseCase,
  ) : super(UserMarkerState()) {
    on<GetStartListeningLocation>((event, emit) {
      getStartListeningLocationUseCase.execute(
        event.hereMapController,
        event.userId,
      );
      emit(UserMarkerState());
    });

    on<GetAllUsersMarkerLive>((event, emit) {
      getAllUsersLocationMarkerLiveUseCase.execute(
        event.hereMapController,
        event.data,
      );
      emit(UserMarkerState());
    });
  }
}
