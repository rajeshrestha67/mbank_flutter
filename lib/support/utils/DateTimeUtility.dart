import 'package:intl/intl.dart';

class DateTimeUtility {
  static String FORMAT_0 = "dd-MM-yyyy";
  static String FORMAT_1 = "yyyy-MM-dd";
  static String FORMAT_2 = "dd/MM/yyyy";
  static String FORMAT_3 = "MM/dd/yyyy";
  static String FORMAT_4 = "MMMM dd, yyyy";
  static String FORMAT_5 = "yyyy-MM-dd HH:mm:ss";
  static String FORMAT_6 = "h:mm a, EEE, MMM d";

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

  String getFormatedDate(DateTime date, String format) {
    return DateFormat(format).format(date);
  }
}
