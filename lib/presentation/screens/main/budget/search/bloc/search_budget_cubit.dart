import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'search_budget_cubit.freezed.dart';
part 'search_budget_state.dart';

class SearchBudgetCubit extends Cubit<SearchBudgetState> {
  SearchBudgetCubit(this._searchBudgetUC, this._searchHelper)
    : super(const SearchBudgetState.initial());

  final SearchBudgetUC _searchBudgetUC;
  final RecentSearchHelper _searchHelper;

  final controller = TextEditingController();
  final params = ValueNotifier(PaginationParams(pagination: true));
  final resentSearch = ValueNotifier<List<String>>([]);

  Future<void> initRecentSearch() async {
    resentSearch.value = await _searchHelper.getBudgetRecentSearch();
  }

  late PagingController<int, Budget> pagination = PagingController<int, Budget>(
    getNextPageKey: (state) => (state.keys?.last ?? 0) + 1,
    fetchPage: _fetchPage,
  );

  Future<List<Budget>> _fetchPage(int pageKey) async {
    final searchText = params.value.search?.trim();

    if (searchText == null || searchText.isEmpty) {
      return <Budget>[];
    }

    final result = await _searchBudgetUC(params.value.copyWith(page: pageKey));

    return result.fold(
      (error) {
        pagination.value = pagination.value.copyWith(
          error: error,
          isLoading: false,
        );
        return <Budget>[];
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

  Future<void> onBudgetSelect(BuildContext context, Budget item) async {
    _searchHelper.addBudgetRecentSearch(item.title);
    //await CreateBudgetRoute(id: item.id).push<Budget>(context);
  }

  @override
  Future<void> close() {
    params.dispose();
    resentSearch.dispose();
    pagination.dispose();
    return super.close();
  }
}
