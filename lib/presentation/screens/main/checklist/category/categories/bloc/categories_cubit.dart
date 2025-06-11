import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'categories_state.dart';
part 'categories_cubit.freezed.dart';

class CategoriesCubit extends Cubit<CategoriesState> {
  CategoriesCubit(this._getCategoryUC) : super(const CategoriesState.initial());

  final GetCategoryUC _getCategoryUC;
  final selected = ValueNotifier<Category?>(null);

  void init() {
    _getCategory();
  }

  Future<void> _getCategory() async {
    emit(CategoriesState.loading());
    (await _getCategoryUC()).fold(
      (error) {
        emit(CategoriesState.failed());
      },
      (response) {
        emit(CategoriesState.success(response));
      },
    );
  }

  Future<void> onCreateCategory(BuildContext context, {Category? item}) async {
    final result = await CreateCategoryRoute(
      $extra: item,
    ).push<Category>(context);

    if (result != null) {
      final items = state.maybeWhen(
        success: (items) => items,
        orElse: () => <Category>[],
      );

      if (items.any((e) => e.id == result.id)) {
        if (result.isDeleted) {
          emit(
            CategoriesState.success(
              [...items]..removeWhere((e) => e.id == result.id),
            ),
          );
        } else {
          logger.fine(result);
          final index = items.indexWhere((e) => e.id == result.id);
          final categories = [...items][index] = result;
          emit(
            CategoriesState.success(
              [...items]..replaceRange(index, index + 1, [categories]),
            ),
          );
        }
      } else {
        emit(CategoriesState.success([...items]..add(result)));
      }
    }
  }
}
