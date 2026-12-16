import 'package:intl/intl.dart';

/// English formatting.
class Fmt {
  const Fmt._();

  static const String _loc = 'en_US';

  static String number(num n, String lang) =>
      NumberFormat.decimalPattern(_loc).format(n);

  /// `EGP 12,500`
  static String price(num n, String lang) => 'EGP ${number(n, lang)}';

  /// `10:32 AM`
  static String time(DateTime d, String lang) =>
      DateFormat('h:mm a', _loc).format(d.toLocal());

  static String date(DateTime d, String lang) =>
      DateFormat.yMMMd(_loc).format(d.toLocal());

  static String year(DateTime d, String lang) =>
      NumberFormat('0', _loc).format(d.toLocal().year);

  /// `4.8`
  static String rating(num r, String lang) =>
      NumberFormat('0.0', _loc).format(r);

  static bool sameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;
}
