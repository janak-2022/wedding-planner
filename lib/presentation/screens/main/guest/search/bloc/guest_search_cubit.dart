import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'guest_search_cubit.freezed.dart';
part 'guest_search_state.dart';

class GuestSearchCubit extends Cubit<GuestSearchState> {
  GuestSearchCubit(this._guestSearchUC)
    : super(const GuestSearchState.initial());

  final GuestSearchUC _guestSearchUC;
  final params = ValueNotifier(PaginationParams());

  final resentSearch = ValueNotifier<List<String>>([]);

  void init() {
    _getRecentSearch();
  }

  Future<void> _getRecentSearch() async {
    resentSearch.value = await _guestSearchUC.getRecentSearch();
    resentSearch.value = [
      'Laura Schneider',
      'Maximilian Schmidt',
      'Felix Hoffmann',
      'Lena Weber',
    ];
  }

  late PagingController<int, Guest> pagination = PagingController<int, Guest>(
    getNextPageKey: (state) => (state.keys?.last ?? 0) + 1,
    fetchPage: _fetchPage,
  );

  Future<List<Guest>> _fetchPage(int pageKey) async {
    final searchText = params.value.search?.trim();

    if (searchText == null || searchText.isEmpty) {
      return <Guest>[];
    }

    final result = await _guestSearchUC(params.value.copyWith(page: pageKey));

    return result.fold(
      (error) {
        pagination.value = pagination.value.copyWith(
          error: error,
          isLoading: false,
        );
        return <Guest>[];
      },
      (response) {
        pagination.value = pagination.value.copyWith(
          hasNextPage: !response.isLastPage(),
        );

        resentSearch.value = [];

        return response.docs;
      },
    );
  }

  Future<void> search({String? text}) async {
    params.value = params.value.copyWith(search: text);
    pagination.refresh();
  }
}
