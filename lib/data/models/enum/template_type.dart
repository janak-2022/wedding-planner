import 'package:perfect_wedding_planner/index.dart';

enum TemplateType {
  template1(AppImages.impTemplate1),
  template2(AppImages.impTemplate2),
  template3(AppImages.impTemplate3),
  template4(AppImages.impTemplate4),
  template5(AppImages.impTemplate5),
  template6(AppImages.impTemplate6),
  template7(AppImages.impTemplate7),
  template8(AppImages.impTemplate8),
  none('');

  final String cover;

  const TemplateType(this.cover);

  static TemplateType? fromName(String name) {
    try {
      return TemplateType.values.firstWhere((e) => e.name == name);
    } catch (_) {
      return null;
    }
  }

  T when<T>({
    required T Function() template1,
    required T Function() template2,
    required T Function() template3,
    required T Function() template4,
    required T Function() template5,
    required T Function() template6,
    required T Function() template7,
    required T Function() template8,
    required T Function() none,
  }) {
    switch (this) {
      case TemplateType.template1:
        return template1();
      case TemplateType.template2:
        return template2();
      case TemplateType.template3:
        return template3();
      case TemplateType.template4:
        return template4();
      case TemplateType.template5:
        return template5();
      case TemplateType.template6:
        return template6();
      case TemplateType.template7:
        return template7();
      case TemplateType.template8:
        return template8();
      case TemplateType.none:
        return none();
    }
  }
}
