class DateTimeManager {
  DateTimeManager._();
  static String getCurrentDateTime() {
    DateTime now = DateTime.now();
    return now.toIso8601String();
  }
}
