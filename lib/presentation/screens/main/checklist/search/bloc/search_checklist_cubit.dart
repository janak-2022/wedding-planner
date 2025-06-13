import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'search_checklist_cubit.freezed.dart';
part 'search_checklist_state.dart';

class SearchChecklistCubit extends Cubit<SearchChecklistState> {
  SearchChecklistCubit(this._searchChecklistUC)
    : super(const SearchChecklistState.initial());

  final SearchChecklistUC _searchChecklistUC;

  final search = TextEditingController();
  final ValueNotifier<List<Checklist>> searchHistory = ValueNotifier([]);
  final ValueNotifier<List<String>> recentHistory = ValueNotifier([]);

  Future<void> guestSearch() async {
    emit(SearchChecklistState.loading());
    (await _searchChecklistUC(PaginationParams(search: search.text))).fold(
      (error) {
        emit(SearchChecklistState.failed());
      },
      (response) {
        emit(SearchChecklistState.success(response));
      },
    );
  }
}
