import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

enum ThemeType { green, blue, pink, orange }

class ThemeCubit extends Cubit<ThemeData> {
  ThemeCubit(this.context) : super(AppTheme().greenTheme(context));
  final BuildContext context;

  void changeTheme(BuildContext context, ThemeType theme) {
    switch (theme) {
      case ThemeType.green:
        emit(AppTheme().greenTheme(context));
        break;
      case ThemeType.blue:
        emit(AppTheme().blueTheme(context));
        break;
      case ThemeType.pink:
        emit(AppTheme().pinkTheme(context));
        break;
      case ThemeType.orange:
        emit(AppTheme().orangeTheme(context));
        break;
    }
  }
}
