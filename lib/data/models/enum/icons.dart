import 'package:perfect_wedding_planner/index.dart';

enum IconType {
  pride(AppIcons.icAppIconPride, 'Icon 1'),
  blue(AppIcons.icAppIconBlue, 'Icon 2'),
  green(AppIcons.icAppIconGreen, 'Icon 3'),
  orange(AppIcons.icAppIconOrange, 'Icon 4'),
  pink(AppIcons.icAppIconPink, 'Icon 5');

  final String icon;
  final String title;

  const IconType(this.icon, this.title);

  static IconType fromName(String name) {
    try {
      return IconType.values.firstWhere((e) => e.name == name);
    } catch (_) {
      return IconType.green;
    }
  }

  T when<T>({
    required T Function() pride,
    required T Function() blue,
    required T Function() green,
    required T Function() orange,
    required T Function() pink,
  }) {
    switch (this) {
      case IconType.pride:
        return pride();
      case IconType.blue:
        return blue();
      case IconType.green:
        return green();
      case IconType.orange:
        return orange();
      case IconType.pink:
        return pink();
    }
  }
}
