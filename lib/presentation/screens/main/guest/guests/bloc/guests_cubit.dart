import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'guests_state.dart';
part 'guests_cubit.freezed.dart';

class GuestsCubit extends Cubit<GuestsState> {
  GuestsCubit() : super(const GuestsState.initial());
}
