import 'package:intl/intl.dart';

String formatCOP(int amount) {
  final formatter = NumberFormat.currency(
    locale: 'es_CO',
    symbol: r'$',
    decimalDigits: 0,
  );

  return '${formatter.format(amount)} COP';
}
