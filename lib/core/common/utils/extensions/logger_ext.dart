import 'package:logging/logging.dart';
import 'package:perfect_wedding_planner/index.dart';

Logger _getLogger(String className) {
  final time = DateTime.now().toDateTime();
  return Logger('$className - $time');
}

extension LoggerExtension on Object {
  String get className => runtimeType.toString();

  Logger get logger => _getLogger(this.className);
}

class LoggerHelper {
  static Logger getLogger(Type type) => _getLogger(type.toString());
}
