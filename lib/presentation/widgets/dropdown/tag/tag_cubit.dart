import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'tag_cubit.freezed.dart';

part 'tag_state.dart';

class TagCubit extends Cubit<TagState> {
  TagCubit(this._getTagsUC, this._createTagUC, this._updateTagUC)
    : super(const TagState.initial());

  final GetTagsUC _getTagsUC;
  final CreateTagUC _createTagUC;
  final UpdateTagUC _updateTagUC;

  final isLoading = ValueNotifier(false);

  final items = ValueNotifier<List<DropDown>>([]);

  Future<void> init() async {
    _getTags();
  }

  Future<void> _getTags() async {
    emit(TagState.loading());
    (await _getTagsUC()).fold(
      (error) {
        emit(TagState.failed());
      },
      (response) {
        items.value = response;
        emit(TagState.success());
      },
    );
  }

  Future<void> onCreateTag(BuildContext context, {required String name}) async {
    isLoading.value = true;

    final params = DropDownParams(name: name);

    (await _createTagUC(params)).fold(
      (error) {
        return isLoading.value = false;
      },
      (response) {
        items.value = [response.data!, ...items.value];
        isLoading.value = false;
        context.pop(response.data);
      },
    );
  }

  Future<void> onUpdateTag(
    BuildContext context, {
    required String id,
    required String name,
  }) async {
    isLoading.value = true;

    final params = DropDownParams(id: id, name: name);

    (await _updateTagUC(params)).fold(
      (error) {
        return isLoading.value = false;
      },
      (response) {
        List<DropDown> items = List<DropDown>.from(this.items.value);
        this.items.value = items.updateWhere((e) => e.id == id, response.data!);
        isLoading.value = false;
        context.pop(response.data);
      },
    );
  }
}
