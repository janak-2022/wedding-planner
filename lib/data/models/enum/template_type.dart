import 'package:perfect_wedding_planner/index.dart';

enum TemplateType {
  template1(AppImages.impTemplate1),
  template2(AppImages.impTemplate2),
  template3(AppImages.impTemplate3),
  template4(AppImages.impTemplate4),
  template5(AppImages.impTemplate5);

  final String cover;

  const TemplateType(this.cover);

  static TemplateType? fromName(String name) {
    try {
      return TemplateType.values.firstWhere((e) => e.name == name);
    } catch (_) {
      return null;
    }
  }
}
