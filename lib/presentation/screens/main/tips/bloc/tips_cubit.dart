import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'tips_cubit.freezed.dart';
part 'tips_state.dart';

class TipsCubit extends Cubit<TipsState> {
  TipsCubit(this._getTipsUC, this._getTipsDetailsUC)
    : super(const TipsState.initial());

  final GetTipsUC _getTipsUC;
  final GetTipsDetailsUC _getTipsDetailsUC;

  final data = ValueNotifier<Blog>(Blog());
  final items = ValueNotifier<List<Blog>>([]);

  void init(BuildContext context) {
    data.value = data.value.copyWith(id: context.getPathParam(pId));

    if (data.value.id.isNotEmpty) {
      getTipsDetails();
    } else {
      getTips();
    }
  }

  Future<void> getTips({bool refresh = false}) async {
    emit(refresh ? TipsState.refresh() : TipsState.loading());

    (await _getTipsUC(PaginationParams())).fold(
      (error) {
        error.message.showSnackBar();
        emit(TipsState.failed());
      },
      (response) {
        items.value = response;
        emit(TipsState.success());
      },
    );
  }

  Future<void> getTipsDetails({bool refresh = false}) async {
    emit(refresh ? TipsState.refresh() : TipsState.loading());

    (await _getTipsDetailsUC(data.value.id)).fold(
      (error) {
        error.message.showSnackBar();
        emit(TipsState.failed());
      },
      (response) {
        data.value = response;
        emit(TipsState.success());
      },
    );
  }

  void onFavourite(BuildContext context, Blog data) {}

  Future<void> onShareTips(BuildContext context, Blog data) async {
    await ShareHelper.instance.shareTips(data.title, data.id);
  }
}
