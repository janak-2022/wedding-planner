enum TemplateType {
  template1,
  template2,
  template3,
  template4,
  template5,
  template6;

  static TemplateType? fromName(String name) {
    try {
      return TemplateType.values.firstWhere((e) => e.name == name);
    } catch (_) {
      return null;
    }
  }
}
