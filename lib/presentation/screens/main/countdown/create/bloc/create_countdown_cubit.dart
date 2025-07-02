import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'create_countdown_state.dart';

class CreateCountdownCubit extends Cubit<CreateCountdownState> {
  CreateCountdownCubit() : super(CreateCountdownInitial());
}
