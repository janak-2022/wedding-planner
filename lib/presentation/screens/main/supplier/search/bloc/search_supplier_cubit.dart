import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'search_supplier_state.dart';
part 'search_supplier_cubit.freezed.dart';

class SearchSupplierCubit extends Cubit<SearchSupplierState> {
  SearchSupplierCubit(this._searchSupplierUC, this._searchHelper)
    : super(const SearchSupplierState.initial());

  final SearchSupplierUC _searchSupplierUC;
  final RecentSearchHelper _searchHelper;

  final controller = TextEditingController();
  final params = ValueNotifier(PaginationParams(pagination: true));
  final resentSearch = ValueNotifier<List<String>>([]);

  Future<void> initRecentSearch() async {
    resentSearch.value = await _searchHelper.getSupplierRecentSearch();
  }

  late PagingController<int, Supplier> pagination = PagingController<int, Supplier>(
    getNextPageKey: (state) => (state.keys?.last ?? 0) + 1,
    fetchPage: _fetchPage,
  );

  Future<List<Supplier>> _fetchPage(int pageKey) async {
    final searchText = params.value.search?.trim();

    if (searchText == null || searchText.isEmpty) {
      return <Supplier>[];
    }

    final result = await _searchSupplierUC(params.value.copyWith(page: pageKey));

    return result.fold(
      (error) {
        pagination.value = pagination.value.copyWith(
          error: error,
          isLoading: false,
        );
        return <Supplier>[];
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

  Future<void> onSupplierSelect(BuildContext context, Supplier item) async {
    _searchHelper.addSupplierRecentSearch(item.fullName);
    await CreateSupplierRoute(id: item.id).push<Supplier>(context);
  }

  @override
  Future<void> close() {
    params.dispose();
    resentSearch.dispose();
    pagination.dispose();
    return super.close();
  }
}
