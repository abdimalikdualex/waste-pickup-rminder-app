import 'package:intl/intl.dart';

class DateUtils {
  static String formatDate(DateTime dt) {
    return DateFormat('yyyy-MM-dd').format(dt.toLocal());
  }
}
