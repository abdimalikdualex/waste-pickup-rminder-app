import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest_all.dart' as tzdata;

class TimezoneHelper {
  static void init() {
    tzdata.initializeTimeZones();
  }
}
