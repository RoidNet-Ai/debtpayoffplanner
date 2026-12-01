/// Money in integer hundredths, annual rate in hundredths of a percent.
/// Month-by-month simulation in exact integer arithmetic.
library;

int parseMoney(String text) {
  final s = text.trim().replaceAll(',', '.');
  if (!RegExp(r'^\d{1,7}(\.\d{1,2})?$').hasMatch(s)) {
    throw ArgumentError('Two decimals');
  }
  final parts = s.split('.');
  return int.parse(parts[0]) * 100 +
      (parts.length == 1 ? 0 : int.parse(parts[1].padRight(2, '0')));
}

/// Annual rate as hundredths of a percent: 18.00 -> 1800. Range 0 to 100.
int parsePercent(String text) {
  final s = text.trim().replaceAll(',', '.');
  if (!RegExp(r'^\d{1,3}(\.\d{1,2})?$').hasMatch(s)) {
    throw ArgumentError('Two decimals');
  }
  final parts = s.split('.');
  final n =
      int.parse(parts[0]) * 100 +
      (parts.length == 1 ? 0 : int.parse(parts[1].padRight(2, '0')));
  if (n > 10000) {
    throw ArgumentError('Range');
  }
  return n;
}

String money(int cents) =>
    '${cents ~/ 100}.${(cents % 100).toString().padLeft(2, '0')}';

class PayoffResult {
  const PayoffResult(
    this.months,
    this.totalCents,
    this.interestCents,
    this.firstInterestCents,
  );
  final int months; // -1 when the payment never beats the interest
  final int totalCents, interestCents;
  final int firstInterestCents; // first month's interest, for display
}

PayoffResult payoff(int balanceCents, int annualPct100, int paymentCents) {
  if (balanceCents <= 0 ||
      annualPct100 < 0 ||
      annualPct100 > 10000 ||
      paymentCents <= 0) {
    throw ArgumentError('Inputs');
  }
  // Monthly interest: balance * (annual/12) per cent, halves up per month.
  // rate numerator: annualPct100, denominator: 100 * 100 * 12 = 120000.
  int interest(int balance) => (balance * annualPct100 + 60000) ~/ 120000;
  var balance = balanceCents;
  final first = interest(balance);
  if (paymentCents <= first) {
    return PayoffResult(-1, 0, 0, first);
  }
  var months = 0;
  var total = 0;
  while (balance > 0 && months < 1200) {
    final i = interest(balance);
    final due = balance + i;
    final pay = paymentCents >= due ? due : paymentCents;
    total += pay;
    balance = due - pay;
    months++;
  }
  if (balance > 0) {
    return PayoffResult(-1, 0, 0, first);
  }
  return PayoffResult(months, total, total - balanceCents, first);
}
