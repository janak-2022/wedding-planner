import 'package:perfect_wedding_planner/index.dart';

enum IconType {
  blue(AppIcons.icAppIconBlue, 'Icon 1'),
  green(AppIcons.icAppIconGreen, 'Icon 2'),
  orange(AppIcons.icAppIconOrange, 'Icon 3'),
  pink(AppIcons.icAppIconPink, 'Icon 4');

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
    required T Function() blue,
    required T Function() green,
    required T Function() orange,
    required T Function() pink,
  }) {
    switch (this) {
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
