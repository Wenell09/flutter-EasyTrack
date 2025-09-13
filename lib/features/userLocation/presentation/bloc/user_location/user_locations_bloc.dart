import 'package:bloc/bloc.dart';
import 'package:flutter_easy_track/features/userLocation/domain/entities/user_locations_entity.dart';
import 'package:flutter_easy_track/features/userLocation/domain/usecases/add_user_location_use_case.dart';
import 'package:flutter_easy_track/features/userLocation/domain/usecases/get_all_user_locations_use_case.dart';
part 'user_locations_event.dart';
part 'user_locations_state.dart';

class UserLocationsBloc extends Bloc<UserLocationsEvent, UserLocationsState> {
  final AddUserLocationUseCase addUserLocationUseCase;
  final GetAllUserLocationsUseCase getAllUserLocationsUseCase;
  UserLocationsBloc(
    this.getAllUserLocationsUseCase,
    this.addUserLocationUseCase,
  ) : super(UserLocationsInitial()) {
    on<AddUserLocations>((event, emit) async {
      emit(UserLocationsLoading());
      try {
        await addUserLocationUseCase.execute(event.data);
        emit(UserLocationsAddSuccess());
        add(GetAllUserLocations());
      } catch (e) {
        emit(UserLocationsError());
      }
    });

    on<GetAllUserLocations>((event, emit) async {
      emit(UserLocationsLoading());
      try {
        final data = await getAllUserLocationsUseCase.execute();
        emit(UserLocationsLoaded(data: data));
      } catch (e) {
        emit(UserLocationsError());
      }
    });
  }
}
