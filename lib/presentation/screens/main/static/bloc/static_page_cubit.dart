import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'static_page_cubit.freezed.dart';
part 'static_page_state.dart';

enum StaticPageType { aboutUs, privacyPolicy, termsAndCondition, none }

class StaticPageCubit extends Cubit<StaticPageState> {
  StaticPageCubit() : super(const StaticPageState.initial());

  final type = ValueNotifier<StaticPageType>(StaticPageType.none);

  void init(BuildContext context) {
    type.value = context.getExtras<StaticPageType>() ?? StaticPageType.none;
    _getStaticPageData();
  }

  Future<void> _getStaticPageData() async {}
}
