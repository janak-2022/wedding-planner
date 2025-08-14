import 'dart:ui';

import 'package:perfect_wedding_planner/index.dart';

enum IconType {
  icon1(AppIcons.icAppLogo, 'Icon 1', AppColors.greenPrimary),
  icon2(AppIcons.icAppLogo, 'Icon 2', AppColors.bluePrimary),
  icon3(AppIcons.icAppLogo, 'Icon 3', AppColors.pinkPrimary),
  icon4(AppIcons.icAppLogo, 'Icon 4', AppColors.orangePrimary);

  final String icon;
  final String name;
  final Color color;

  const IconType(this.icon, this.name, this.color);

  static IconType? fromName(String name) {
    try {
      return IconType.values.firstWhere((e) => e.name == name);
    } catch (_) {
      return null;
    }
  }

  T when<T>({
    required T Function() icon1,
    required T Function() icon2,
    required T Function() icon3,
    required T Function() icon4,
  }) {
    switch (this) {
      case IconType.icon1:
        return icon1();
      case IconType.icon2:
        return icon2();
      case IconType.icon3:
        return icon3();
      case IconType.icon4:
        return icon4();
    }
  }
}
