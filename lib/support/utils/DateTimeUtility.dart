import 'package:intl/intl.dart';

class DateTimeUtility {
  static String FORMAT_0 = "dd-MM-yyyy";
  static String FORMAT_1 = "yyyy-MM-dd";
  static String FORMAT_2 = "dd/MM/yyyy";
  static String FORMAT_3 = "MM/dd/yyyy";
  static String FORMAT_4 = "MMMM dd, yyyy";
  static String FORMAT_5 = "yyyy-MM-dd HH:mm:ss";
  static String FORMAT_6 = "h:mm a, EEE, MMM d";
  static String FORMAT_7 = "h:mm a, EEE, MMM d, yy";

  static String convertDateFormat(String dateStr, String inputFormat, String outputFormat) {
    try {
      final inputFormatter = DateFormat(inputFormat);
      final date = inputFormatter.parse(dateStr);

      final outputFormatter = DateFormat(outputFormat);
      return outputFormatter.format(date);
    } catch (e) {
      print('Error converting date: $e');
      return "";
    }
  }

  static String getFormatedDate(DateTime date, String format) {
    return DateFormat(format).format(date);
  }

  static String subtractTime(String t1, String t2) {
    DateFormat format = DateFormat("HH:mm");
    DateTime time1 = format.parse(t1);
    DateTime time2 = format.parse(t2);

    Duration diff = time2.difference(time1);

    if (diff.inHours == 0) {
      return "${diff.inMinutes}min";
    }
    return "${diff.inHours}hr ${diff.inMinutes.remainder(60)}min";
  }
}
