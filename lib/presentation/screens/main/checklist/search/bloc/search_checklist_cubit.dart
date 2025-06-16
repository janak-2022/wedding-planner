import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'search_checklist_cubit.freezed.dart';
part 'search_checklist_state.dart';

class SearchChecklistCubit extends Cubit<SearchChecklistState> {
  SearchChecklistCubit(this._searchChecklistUC, this._searchHelper)
    : super(const SearchChecklistState.initial());

  final SearchChecklistUC _searchChecklistUC;
  final RecentSearchHelper _searchHelper;

  final controller = TextEditingController();
  final params = ValueNotifier(PaginationParams());
  final resentSearch = ValueNotifier<List<String>>([]);

  Future<void> initRecentSearch() async {
    resentSearch.value = await _searchHelper.getChecklistRecentSearch();
  }

  late PagingController<int, Checklist> pagination =
      PagingController<int, Checklist>(
        getNextPageKey: (state) => (state.keys?.last ?? 0) + 1,
        fetchPage: _fetchPage,
      );

  Future<List<Checklist>> _fetchPage(int pageKey) async {
    final searchText = params.value.search?.trim();

    if (searchText == null || searchText.isEmpty) {
      return <Checklist>[];
    }

    final result = await _searchChecklistUC(
      params.value.copyWith(page: pageKey),
    );

    return result.fold(
      (error) {
        pagination.value = pagination.value.copyWith(
          error: error,
          isLoading: false,
        );
        return <Checklist>[];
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

  Future<void> onChecklistSelect(BuildContext context, Checklist item) async {
    _searchHelper.addChecklistRecentSearch(item.title);
    await CreateChecklistRoute(id: item.id).push<Checklist>(context);
  }

  @override
  Future<void> close() {
    params.dispose();
    resentSearch.dispose();
    pagination.dispose();
    return super.close();
  }
}
