import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'categories_cubit.freezed.dart';

part 'categories_state.dart';

class CategoriesCubit extends Cubit<CategoriesState> {
  CategoriesCubit(this._getCategoryUC) : super(const CategoriesState.initial());

  final GetCategoryUC _getCategoryUC;

  final items = ValueNotifier<List<Category>>([]);
  final selected = ValueNotifier<Category?>(null);

  Future<void> init() async {
    _getCategory();
  }

  Future<void> _getCategory() async {
    emit(CategoriesState.loading());
    (await _getCategoryUC()).fold(
      (error) {
        emit(CategoriesState.failed());
      },
      (response) {
        items.value = response;
        emit(CategoriesState.success());
      },
    );
  }

  Future<void> onCreateCategory(BuildContext context, {Category? item}) async {
    final result = await CreateCategoryRoute($extra: item).push<Category>(context);

    if (result != null) {
      final index = items.value.indexWhere((e) => e.id == result.id);

      if (index != -1) {
        if (result.isDeleted) {
          if(selected.value?.id == result.id){
            selected.value = null;
          }
          items.value = [...items.value]..removeAt(index);
        } else {
          selected.value = result;
          items.value = [...items.value]..[index] = result;
        }
      } else {
        selected.value = result;
        items.value = [...items.value, result];
      }

      emit(CategoriesState.success());
    }
  }
}
