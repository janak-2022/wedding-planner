import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'dropdown_cubit.freezed.dart';

part 'dropdown_state.dart';

class DropDownCubit extends Cubit<DropDownState> {
  DropDownCubit(
    this._getTagsUseCase,
    this._getMenusUseCase,
    this._getTablesUseCase,
    this._getEventsUseCase,
    this._getRelationshipsUseCase,
    this._getAccommodationsUseCase,
  ) : super(const DropDownState.initial());

  final GetTagsUseCase _getTagsUseCase;
  final GetMenusUseCase _getMenusUseCase;
  final GetTablesUseCase _getTablesUseCase;
  final GetEventsUseCase _getEventsUseCase;
  final GetRelationshipsUseCase _getRelationshipsUseCase;
  final GetAccommodationsUseCase _getAccommodationsUseCase;

  final tables = ValueNotifier<List<DropDown>>([]);
  final menus = ValueNotifier<List<DropDown>>([]);
  final events = ValueNotifier<List<DropDown>>([]);
  final accommodations = ValueNotifier<List<DropDown>>([]);
  final relationships = ValueNotifier<List<DropDown>>([]);
  final tags = ValueNotifier<List<DropDown>>([]);

  Future<void> init() async {
    _getTables();
    _getTags();
    _getAccommodations();
    _getEvents();
    _getRelationships();
    _getMenus();
  }

  Future<void> _getTables() async {
    emit(DropDownState.loading());
    (await _getTablesUseCase()).fold((error) => emit(DropDownState.failed()), (
      response,
    ) {
      tables.value = response;
      emit(DropDownState.success());
    });
  }

  Future<void> _getMenus() async {
    emit(DropDownState.loading());
    (await _getMenusUseCase()).fold((error) => emit(DropDownState.failed()), (
      response,
    ) {
      menus.value = response;
      emit(DropDownState.success());
    });
  }

  Future<void> _getAccommodations() async {
    emit(DropDownState.loading());
    (await _getAccommodationsUseCase()).fold(
      (error) => emit(DropDownState.failed()),
      (response) {
        accommodations.value = response;
        emit(DropDownState.success());
      },
    );
  }

  Future<void> _getEvents() async {
    emit(DropDownState.loading());
    (await _getEventsUseCase()).fold((error) => emit(DropDownState.failed()), (
      response,
    ) {
      events.value = response;
      emit(DropDownState.success());
    });
  }

  Future<void> _getRelationships() async {
    emit(DropDownState.loading());
    (await _getRelationshipsUseCase()).fold(
      (error) => emit(DropDownState.failed()),
      (response) {
        relationships.value = response;
        emit(DropDownState.success());
      },
    );
  }

  Future<void> _getTags() async {
    emit(DropDownState.loading());
    (await _getTagsUseCase()).fold((error) => emit(DropDownState.failed()), (
      response,
    ) {
      tags.value = response;
      emit(DropDownState.success());
    });
  }
}
