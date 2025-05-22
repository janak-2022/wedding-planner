import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'checklist_state.dart';
part 'checklist_cubit.freezed.dart';

class ChecklistCubit extends Cubit<ChecklistState> {
  ChecklistCubit() : super(const ChecklistState.initial());
}
