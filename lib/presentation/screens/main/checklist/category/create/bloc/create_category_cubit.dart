import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'create_category_state.dart';
part 'create_category_cubit.freezed.dart';

class CreateCategoryCubit extends Cubit<CreateCategoryState> {
  CreateCategoryCubit(
    this._createCategoryUC,
    this._updateCategoryUC,
    this._deleteCategoryUC,
  ) : super(const CreateCategoryState.initial());

  final formKey = GlobalKey<FormState>();

  final item = ValueNotifier<Category?>(null);

  final name = TextEditingController();
  final icon = ValueNotifier<CategoryIcon?>(null);

  final CreateCategoryUC _createCategoryUC;
  final UpdateCategoryUC _updateCategoryUC;
  final DeleteCategoryUC _deleteCategoryUC;

  void init(BuildContext context) {
    final item = context.getExtras<Category>();
    if (item != null) {
      this.item.value = item;
      name.text = item.name;
      icon.value = CategoryIcon.fromName(item.icon);
    }
  }

  Future<void> onCreateCategory(BuildContext context) async {
    if (formKey.currentState?.validate() ?? false) {
      if (icon.value == null) {
        context.strings.erCategoryIconEmpty.showSnackBar();
        return;
      }

      emit(const CreateCategoryState.loading());

      final param = Category(
        name: name.text.trim(),
        icon: icon.value?.name ?? '',
      );

      (await _createCategoryUC(param)).fold(
        (error) => emit(CreateCategoryState.failed()),
        (response) {
          emit(CreateCategoryState.success());
          context.pop(response.data);
        },
      );
    }
  }

  Future<void> onUpdateCategory(BuildContext context) async {
    if (formKey.currentState?.validate() ?? false) {
      if (icon.value == null) {
        context.strings.erCategoryIconEmpty.showSnackBar();
        return;
      }

      emit(const CreateCategoryState.loading());

      final param = Category(
        id: item.value?.id,
        name: name.text.trim(),
        icon: icon.value?.name ?? '',
      );

      (await _updateCategoryUC(param)).fold(
        (error) => emit(CreateCategoryState.failed()),
        (response) {
          emit(CreateCategoryState.success());
          context.pop(response.data);
        },
      );
    }
  }

  Future<void> onDeleteCategory(BuildContext context, String id) async {
    final result = await showDeleteConfirmationDialog(
      context,
      message: context.strings.deleteCategoryMessage,
    );

    if (result == true) {
      LoadingDialog(context).show();
      (await _deleteCategoryUC(id)).fold(
        (error) => LoadingDialog(context).hide(),
        (response) {
          LoadingDialog(context).hide();
          context.pop(item.value?.copyWith(isDeleted: true));
        },
      );
    }
  }

  @override
  Future<void> close() {
    name.dispose();
    icon.dispose();
    return super.close();
  }
}
