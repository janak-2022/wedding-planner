import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';
import 'package:url_launcher/url_launcher.dart';

part 'static_page_cubit.freezed.dart';
part 'static_page_state.dart';

class StaticPageCubit extends Cubit<StaticPageState> {
  StaticPageCubit(this._getStaticPageUseCase)
    : super(const StaticPageState.initial());

  final GetStaticPageUseCase _getStaticPageUseCase;

  final type = ValueNotifier<StaticPage>(StaticPage.none);

  void init(BuildContext context) {
    type.value = context.getExtras<StaticPage>() ?? StaticPage.none;
    if (type.value != StaticPage.none) {
      _getStaticPageData();
    }
  }

  Future<void> _getStaticPageData() async {
    emit(const StaticPageState.loading());

    (await _getStaticPageUseCase(type.value)).fold(
      (error) {
        error.message.showSnackBar();
        emit(const StaticPageState.failed());
      },
      (response) {
        emit(StaticPageState.success(response));
      },
    );
  }
}

Future<void> onLinkTap(String? url, _, _) async {
  if (url == null || url.isEmpty) {
    return;
  }
  final cleanUrl = url.replaceAll('"', '');
  final uri = Uri.tryParse(cleanUrl);
  if (uri == null) {
    return;
  }
  try {
    if (await canLaunchUrl(uri)) {
      unawaited(launchUrl(uri));
    }
  } on Object catch (error, st) {}
}
