import 'package:debtpayoffplanner/core/debt_math.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('parse money and annual rate with range checks', () {
    expect(parseMoney('12000'), 1200000);
    expect(parseMoney('400,50'), 40050);
    expect(() => parseMoney('1.999'), throwsArgumentError);
    expect(() => parseMoney(''), throwsArgumentError);
    expect(parsePercent('18.00'), 1800);
    expect(parsePercent('0'), 0);
    expect(() => parsePercent('100.01'), throwsArgumentError);
  });
  test('closed sample: 41 months, 16,061.94 paid, 4,061.94 interest', () {
    final r = payoff(1200000, 1800, 40000);
    expect(r.firstInterestCents, 18000); // 12,000.00 at 1.5%
    expect(r.months, 41);
    expect(r.totalCents, 1606194);
    expect(r.interestCents, 406194);
  });
  test('a larger payment shortens the wait and the interest', () {
    final r = payoff(1200000, 1800, 60000);
    expect(r.months, 24);
    expect(r.totalCents, 1437393);
    expect(r.interestCents, lessThan(406194));
  });
  test('payment at or below the interest never pays off', () {
    expect(payoff(1200000, 1800, 18000).months, -1);
    expect(payoff(1200000, 1800, 15000).months, -1);
  });
  test('the final payment is smaller than a full one', () {
    // 100.00 at 12% annual (1% monthly), payment 150.00 -> one month, 101.00.
    final r = payoff(10000, 1200, 15000);
    expect(r.months, 1);
    expect(r.totalCents, 10100);
    expect(r.interestCents, 100);
  });
  test('zero rate divides evenly with no interest', () {
    final r = payoff(120000, 0, 10000);
    expect(r.months, 12);
    expect(r.interestCents, 0);
    expect(r.firstInterestCents, 0);
  });
  test(
    'property: totals reconcile and a bigger payment never takes longer',
    () {
      for (var bal = 50000; bal <= 950000; bal += 137777) {
        for (var rate = 0; rate <= 3600; rate += 517) {
          var prevMonths = 1201;
          for (var pay = 20000; pay <= 90000; pay += 17999) {
            final r = payoff(bal, rate, pay);
            if (r.months < 0) {
              continue; // too small at this rate; larger payments may work
            }
            expect(r.totalCents, bal + r.interestCents);
            expect(r.interestCents, greaterThanOrEqualTo(0));
            expect(r.months, lessThanOrEqualTo(prevMonths));
            prevMonths = r.months;
          }
        }
      }
    },
  );
}
