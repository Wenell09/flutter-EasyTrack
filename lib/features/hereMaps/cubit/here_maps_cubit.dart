import 'package:bloc/bloc.dart';
import 'package:here_sdk/mapview.dart';

part 'here_maps_state.dart';

class HereMapsCubit extends Cubit<HereMapsState> {
  HereMapsCubit() : super(HereMapsState(null));

  getController(HereMapController heremapController) {
    emit(HereMapsState(heremapController));
  }
}
