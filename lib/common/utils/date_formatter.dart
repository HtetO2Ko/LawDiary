import 'package:intl/intl.dart';
import 'package:law_diary/common/constants/app_constants.dart';

class DateFormatter {
  static final DateFormat _dateFormatDDMMYYYY =
      DateFormat(AppConstants.dateFormatDDMMYYYY);

  static final DateFormat _dateFormatYYYYMMDD =
      DateFormat(AppConstants.dateFormatYYYYMMDD);

  static String formatDDMMYYYY(DateTime date) {
    return _dateFormatDDMMYYYY.format(date);
  }

  static DateTime parseDDMMYYYY(String dateString) {
    return _dateFormatDDMMYYYY.parse(dateString);
  }

  static String formatYYYYMMDD(DateTime date) {
    return _dateFormatYYYYMMDD.format(date);
  }

  static DateTime parseYYYYMMDD(String dateString) {
    return _dateFormatYYYYMMDD.parse(dateString);
  }
}
