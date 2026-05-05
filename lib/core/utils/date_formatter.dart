import 'package:intl/intl.dart';

String formatDateTime(DateTime date) => DateFormat.yMMMd().add_jm().format(date);

String formatDate(DateTime date) => DateFormat.yMMMd().format(date);

String formatTime(DateTime date) => DateFormat.jm().format(date);