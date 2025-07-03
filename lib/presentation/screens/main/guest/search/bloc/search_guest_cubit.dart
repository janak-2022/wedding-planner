import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'search_guest_cubit.freezed.dart';
part 'search_guest_state.dart';

class SearchGuestCubit extends Cubit<SearchGuestState> {
  SearchGuestCubit(this._searchGuestUC, this._searchHelper)
    : super(const SearchGuestState.initial());

  final SearchGuestUC _searchGuestUC;
  final RecentSearchHelper _searchHelper;

  final controller = TextEditingController();
  final params = ValueNotifier(PaginationParams(pagination: true));
  final resentSearch = ValueNotifier<List<String>>([]);

  Future<void> initRecentSearch() async {
    resentSearch.value = await _searchHelper.getGuestRecentSearch();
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

    final result = await _searchGuestUC(params.value.copyWith(page: pageKey));

    return result.fold(
      (error) {
        pagination.value = pagination.value.copyWith(
          error: error,
          isLoading: false,
        );
        return <Guest>[];
      },
      (response) {
        resentSearch.value = [];

        pagination.value = pagination.value.copyWith(
          hasNextPage: !response.isLastPage(),
        );

        return response.docs;
      },
    );
  }

  Future<void> search({String? text}) async {
    params.value = params.value.copyWith(search: text);
    if (text == null) {
      await initRecentSearch();
    }
    pagination.refresh();
  }

  Future<void> onGuestSelect(BuildContext context, Guest item) async {
    _searchHelper.addGuestRecentSearch(item.fullName);
    await CreateGuestRoutes(id: item.getMainGuestId()).push<Guest>(context);
  }

  @override
  Future<void> close() {
    params.dispose();
    resentSearch.dispose();
    pagination.dispose();
    return super.close();
  }
}
