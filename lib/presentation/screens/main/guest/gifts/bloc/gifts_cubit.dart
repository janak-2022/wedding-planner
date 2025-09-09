import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'gifts_state.dart';
part 'gifts_cubit.freezed.dart';

class GiftsCubit extends Cubit<GiftsState> {
  GiftsCubit() : super(const GiftsState.initial());
}
