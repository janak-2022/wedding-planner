import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:go_router/go_router.dart';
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

  final isLoading = ValueNotifier(false);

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

  Future<void> onCreateAccommodation(
    BuildContext context, {
    required String name,
    required String capacity,
  }) async {
    isLoading.value = true;

    final params = DropDownParams(name: name, capacity: int.tryParse(capacity));

    (await _createAccommodationUC(params)).fold(
      (error) {
        return isLoading.value = false;
      },
      (response) {
        items.value = [response.data!, ...items.value];
        isLoading.value = false;
        context.pop(response.data);
      },
    );
  }

  Future<void> onUpdateAccommodation(
    BuildContext context, {
    required String id,
    required String name,
    required String capacity,
  }) async {
    isLoading.value = true;

    final params = DropDownParams(
      id: id,
      name: name,
      capacity: int.tryParse(capacity),
    );

    (await _updateAccommodationUC(params)).fold(
      (error) {
        return isLoading.value = false;
      },
      (response) {
        List<DropDown> items = List<DropDown>.from(this.items.value);
        this.items.value = items.updateWhere((e) => e.id == id, response.data!);
        isLoading.value = false;
        context.pop(response.data);
      },
    );
  }
}
