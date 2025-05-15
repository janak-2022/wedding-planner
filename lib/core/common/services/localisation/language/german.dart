import 'package:perfect_wedding_planner/index.dart';

class German implements Language {
  @override
  String get appName => 'Perfekter Hochzeitsplaner';

  @override
  String get yes => 'Ja';

  @override
  String get no => 'Nein';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get logout => 'Abmelden';

  @override
  String get logoutMessage =>
      'Sind Sie sicher, dass Sie sich abmelden möchten?';
}
