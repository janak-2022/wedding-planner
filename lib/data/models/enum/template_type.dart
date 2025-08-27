import 'package:perfect_wedding_planner/index.dart';

enum TemplateType {
  template1(AppImages.impTemplate1, AppImages.bgTemplateFrame1),
  template2(AppImages.impTemplate2, AppImages.bgTemplateFrame2),
  template3(AppImages.impTemplate3, AppImages.bgTemplateFrame3),
  template4(AppImages.impTemplate4, ''),
  template5(AppImages.impTemplate5, AppImages.bgTemplateFrame5),
  template6(AppImages.impTemplate6, ''),
  template7(AppImages.impTemplate7, AppImages.bgTemplateFrame7),
  template8(AppImages.impTemplate8, AppImages.bgTemplateFrame8),
  template9(AppImages.impTemplate9, AppImages.bgTemplateFrame9),
  template10(AppImages.impTemplate10, AppImages.bgTemplateFrame3),
  template11(AppImages.impTemplate11, AppImages.bgTemplateFrame11),
  template12(AppImages.impTemplate12, AppImages.bgTemplateFrame12),
  none('', '');

  final String cover;
  final String frame;

  const TemplateType(this.cover, this.frame);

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
    required T Function() template9,
    required T Function() template10,
    required T Function() template11,
    required T Function() template12,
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
      case TemplateType.template9:
        return template9();
      case TemplateType.template10:
        return template10();
      case TemplateType.template11:
        return template11();
      case TemplateType.template12:
        return template12();
      case TemplateType.none:
        return none();
    }
  }
}
