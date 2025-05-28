import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/domain/index.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'dropdown_state.dart';
part 'dropdown_cubit.freezed.dart';

class DropDownCubit extends Cubit<DropDownState> {
  DropDownCubit(
    this._getTablesUseCase,
    this._getEventsUseCase,
    this._getTagsUseCase,
    this._getAccommodationsUseCase,
    this._getMenusUseCase,
    this._getRelationshipsUseCase,
  ) : super(const DropDownState.initial());

  final GetTablesUseCase _getTablesUseCase;
  final GetMenusUseCase _getMenusUseCase;
  final GetAccommodationsUseCase _getAccommodationsUseCase;
  final GetRelationshipsUseCase _getRelationshipsUseCase;
  final GetEventsUseCase _getEventsUseCase;
  final GetTagsUseCase _getTagsUseCase;

  final tables = ValueNotifier<List<DropDown>>([]);
  final menus = ValueNotifier<List<DropDown>>([]);
  final events = ValueNotifier<List<DropDown>>([]);
  final accommodations = ValueNotifier<List<DropDown>>([]);
  final relationships = ValueNotifier<List<DropDown>>([]);
  final tags = ValueNotifier<List<DropDown>>([]);

  Future<void> init() async {
    await _getTables();
    await _getTags();
    await _getAccommodations();
    await _getEvents();
    await _getRelationships();
    await _getMenus();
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
