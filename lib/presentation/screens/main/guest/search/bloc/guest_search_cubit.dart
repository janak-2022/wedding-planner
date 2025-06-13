import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'guest_search_cubit.freezed.dart';
part 'guest_search_state.dart';

class GuestSearchCubit extends Cubit<GuestSearchState> {
  GuestSearchCubit(this._guestSearchUC)
    : super(const GuestSearchState.initial());

  final resentSearch = ValueNotifier<List<String>>([]);

  final GuestSearchUC _guestSearchUC;

  void init() {
    _getRecentSearch();
  }

  Future<void> _getRecentSearch() async {
    resentSearch.value = await _guestSearchUC.getRecentSearch();
    resentSearch.value = [
      'Laura Schneider',
      'Maximilian Schmidt',
      'Felix Hoffmann',
      'Lena Weber'
    ];
  }

  Future<void> search({String? search}) async {
    emit(GuestSearchState.loading());
    (await _guestSearchUC(PaginationParams(search: search))).fold(
      (error) {
        emit(GuestSearchState.failed());
      },
      (response) {
        emit(GuestSearchState.success());
      },
    );
  }
}
