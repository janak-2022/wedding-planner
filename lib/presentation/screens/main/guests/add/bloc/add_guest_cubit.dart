import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'add_guest_state.dart';
part 'add_guest_cubit.freezed.dart';

class AddGuestCubit extends Cubit<AddGuestState> {
  AddGuestCubit() : super(const AddGuestState.initial());

}
