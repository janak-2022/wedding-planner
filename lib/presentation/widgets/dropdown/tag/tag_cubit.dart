import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'tag_cubit.freezed.dart';

part 'tag_state.dart';

class TagCubit extends Cubit<TagState> {
  TagCubit(this._getTagsUC) : super(const TagState.initial());

  final GetTagsUC _getTagsUC;

  final items = ValueNotifier<List<DropDown>>([]);

  Future<void> init() async {
    _getTags();
  }

  Future<void> _getTags() async {
    emit(TagState.loading());
    (await _getTagsUC()).fold((error) => emit(TagState.failed()), (response) {
      items.value = response;
      emit(TagState.success());
    });
  }
}
