import 'package:intl/intl.dart';
import 'package:perfect_wedding_planner/index.dart';

extension IntExt on num {
  String toShortAmount({bool allowDecimal = true}) {
    String format(num n, String suffix) {
      final formatted = allowDecimal
          ? (n % 1 == 0 ? n.toStringAsFixed(0) : n.toStringAsFixed(1))
          : n.toStringAsFixed(0);
      return '$formatted$suffix';
    }

    if (this >= 1e9) {
      return format(this / 1e9, 'B');
    } else if (this >= 1e6) {
      return format(this / 1e6, 'M');
    } else if (this >= 1e3) {
      return format(this / 1e3, 'K');
    } else {
      return allowDecimal
          ? (this % 1 == 0 ? toStringAsFixed(0) : toStringAsFixed(1))
          : toStringAsFixed(0);
    }
  }

  String toMonthName({String format = 'MMM'}) {
    final monthIndex = this.toInt();
    final date = DateTime(2000, monthIndex + 1);
    return DateFormat(format).format(date);
  }
}

String calculatePercentage(num utilized, num total) {
  if (total == 0) return '0%';

  num percent = (utilized / total) * 100;
  if (percent > 100) percent = 100;

  final formatted = percent % 1 == 0
      ? percent.toStringAsFixed(0)
      : percent.toStringAsFixed(1);

  return '$formatted%';
}
