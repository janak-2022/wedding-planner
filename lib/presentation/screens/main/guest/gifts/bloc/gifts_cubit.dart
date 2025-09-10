import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'gifts_cubit.freezed.dart';
part 'gifts_state.dart';

class GiftsCubit extends Cubit<GiftsState> {
  GiftsCubit(this._getGiftsUC) : super(const GiftsState.initial());

  final GetGiftsUC _getGiftsUC;

  void init() => _getGifts();

  Future<void> refresh() async => await _getGifts();

  Future<void> _getGifts({bool refresh = false}) async {
    emit(refresh ? const GiftsState.refresh() : const GiftsState.loading());

    (await _getGiftsUC()).fold((error) {
      emit(GiftsState.failed(error.message));
    }, (response) {
      emit(GiftsState.success(response));
    });
  }
}
