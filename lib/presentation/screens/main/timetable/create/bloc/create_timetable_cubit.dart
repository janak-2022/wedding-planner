import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_timetable_state.dart';
part 'create_timetable_cubit.freezed.dart';

class CreateTimetableCubit extends Cubit<CreateTimetableState> {
  CreateTimetableCubit() : super(const CreateTimetableState.initial());
}
