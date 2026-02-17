import 'package:intl/intl.dart';

extension DateTimeExtention on DateTime {
  String get getDateToApi => DateFormat("yyyy-MM-dd", "en").format(this);

  String get getDateWithTimeToApi =>
      DateFormat("yyyy-MM-dd HH:mm:ss", "en").format(this);

  String get getDateToUi => DateFormat("yyyy/MM/dd", "en").format(this);

  String get getDateWithTimeToUi =>
      DateFormat("yyyy/MM/dd HH:mm:ss", "en").format(this);

  String get getAge {
    final duration = DateTime.now().difference(this);
    return "${duration.inDays ~/ 365 == 0 ? "" : "${duration.inDays ~/ 365} سنة "}${(duration.inDays % 365) ~/ 30 == 0 ? "" : "${(duration.inDays % 365) ~/ 30} شهر "}${(duration.inDays % 365) % 30} يوم ";
  }
}
