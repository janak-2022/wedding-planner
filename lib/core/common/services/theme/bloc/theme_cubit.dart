import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

enum ThemeType { green, blue, pink, orange }

class ThemeCubit extends Cubit<ThemeData> {
  ThemeCubit() : super(AppTheme().greenTheme);

  void changeTheme(ThemeType theme) {
    switch (theme) {
      case ThemeType.green:
        emit(AppTheme().greenTheme);
        break;
      case ThemeType.blue:
        emit(AppTheme().blueTheme);
        break;
      case ThemeType.pink:
        emit(AppTheme().pinkTheme);
        break;
      case ThemeType.orange:
        emit(AppTheme().orangeTheme);
        break;
    }
  }
}
