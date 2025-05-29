import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'accommodation_cubit.freezed.dart';

part 'accommodation_state.dart';

class AccommodationCubit extends Cubit<AccommodationState> {
  AccommodationCubit(
    this._getAccommodationsUC,
    this._createAccommodationUC,
    this._updateAccommodationUC,
  ) : super(const AccommodationState.initial());

  final GetAccommodationsUC _getAccommodationsUC;
  final CreateAccommodationUC _createAccommodationUC;
  final UpdateAccommodationUC _updateAccommodationUC;

  final items = ValueNotifier<List<DropDown>>([]);

  Future<void> init() async {
    _getAccommodations();
  }

  Future<void> _getAccommodations() async {
    emit(AccommodationState.loading());
    (await _getAccommodationsUC()).fold(
      (error) => emit(AccommodationState.failed()),
      (response) {
        items.value = response;
        emit(AccommodationState.success());
      },
    );
  }
}
