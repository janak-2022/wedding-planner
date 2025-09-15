import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'tips_cubit.freezed.dart';

part 'tips_state.dart';

class TipsCubit extends Cubit<TipsState> {
  TipsCubit(this._getTipsUC, this._getTipsDetailsUC, this._tipsFavouriteUC)
    : super(const TipsState.initial());

  final GetTipsUC _getTipsUC;
  final GetTipsDetailsUC _getTipsDetailsUC;
  final TipsFavouriteUC _tipsFavouriteUC;

  final data = ValueNotifier<Blog>(Blog());
  final items = ValueNotifier<List<Blog>>([]);

  void initBlogs(BuildContext context) {
    data.value = context.getExtras<Blog>() ?? Blog();
  }

  void initTips(BuildContext context) {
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

  Future<void> onFavourite(BuildContext context, Blog data) async {
    LoadingDialog(context).show();
    (await _tipsFavouriteUC(data)).fold(
      (error) {
        error.message.showSnackBar();
        LoadingDialog(context).hide();
      },
      (response) {
        LoadingDialog(context).hide();
        if (items.value.isNotEmpty) {
          final items = [...this.items.value];

          this.items.value = items.updateWhere(
            (e) => e.id == response.id,
            response,
          );
        } else {
          this.data.value = response;
        }
      },
    );
  }

  Future<void> onShareTips(BuildContext context, Blog data) async {
    await ShareHelper.instance.shareTips(data.title, data.id);
  }

  Future<void> onShareBlogs(BuildContext context, Blog data) async {
    await ShareHelper.instance.shareBlogs(data.title, data.id);
  }
}
