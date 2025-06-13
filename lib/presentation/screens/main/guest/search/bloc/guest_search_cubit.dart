import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'guest_search_state.dart';
part 'guest_search_cubit.freezed.dart';

class GuestSearchCubit extends Cubit<GuestSearchState> {
  GuestSearchCubit(this._guestSearchUC)
    : super(const GuestSearchState.initial());
  final search = TextEditingController();
  final ValueNotifier<List<SearchData>> searchHistory = ValueNotifier([]);


  final GuestSearchUC _guestSearchUC;

  Future<void> guestSearch() async {
    emit(GuestSearchState.loading());
    (await _guestSearchUC(SearchParam(search: search.text))).fold(
      (error) {
        emit(GuestSearchState.failed());
      },
      (response) {
        emit(GuestSearchState.success(response.data ?? Search()));
      },
    );
  }
}
