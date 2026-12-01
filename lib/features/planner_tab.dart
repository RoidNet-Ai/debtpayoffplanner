import 'package:material_ui/material_ui.dart';

import '../core/strings.dart';
import '../core/debt_math.dart';

class PlannerTab extends StatefulWidget {
  const PlannerTab({super.key, required this.s});
  final S s;
  @override
  State<PlannerTab> createState() => _PlannerTabState();
}

class _PlannerTabState extends State<PlannerTab> {
  final fields = [
    for (final s in ['12000', '18.00', '400']) TextEditingController(text: s),
  ];
  PayoffResult? p;
  @override
  void initState() {
    super.initState();
    compute();
  }

  @override
  void dispose() {
    for (final c in fields) {
      c.dispose();
    }
    super.dispose();
  }

  String t(String en, String ar) => widget.s.rtl ? ar : en;

  void compute() {
    try {
      p = payoff(
        parseMoney(fields[0].text),
        parsePercent(fields[1].text),
        parseMoney(fields[2].text),
      );
    } catch (_) {
      p = null;
    }
  }

  Widget input(int i, String en, String ar) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: TextField(
      key: ValueKey('input$i'),
      controller: fields[i],
      textDirection: TextDirection.ltr,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      decoration: InputDecoration(
        labelText: t(en, ar),
        border: const OutlineInputBorder(),
      ),
      onChanged: (_) => setState(compute),
    ),
  );

  Widget row(String label, String value, TextTheme style) => Padding(
    padding: const EdgeInsets.only(bottom: 4),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(child: Text(label)),
        Text(value, textDirection: TextDirection.ltr, style: style.titleMedium),
      ],
    ),
  );

  String yearsMonths(int months) {
    final y = months ~/ 12, m = months % 12;
    String enN(int n, String one, String many) =>
        n == 1 ? '1 $one' : '$n $many';
    String arN(int n, String one, String two, String few, String many) {
      if (n == 1) return one;
      if (n == 2) return two;
      if (n <= 10) return '$n $few';
      return '$n $many';
    }

    final en = [
      if (y > 0) enN(y, 'year', 'years'),
      if (m > 0) enN(m, 'month', 'months'),
    ].join(' ');
    final ar = [
      if (y > 0) arN(y, 'سنة واحدة', 'سنتان', 'سنوات', 'سنة'),
      if (m > 0) arN(m, 'شهر واحد', 'شهران', 'أشهر', 'شهراً'),
    ].join(' ');
    return t(en, ar);
  }

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme;
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          t('Debt payoff pace', 'إيقاع سداد الدين'),
          style: style.headlineSmall,
        ),
        const SizedBox(height: 8),
        Text(
          t(
            'Sample figures in one two-decimal currency. Lenders set real rates.',
            'أرقام مثال بعملة واحدة من منزلتين. المقرضون يحددون المعدلات الحقيقية.',
          ),
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(t('Inputs', 'المدخلات'), style: style.titleLarge),
                const SizedBox(height: 12),
                input(0, 'Balance', 'الرصيد'),
                input(1, 'Annual rate (percent)', 'المعدل السنوي (في المئة)'),
                input(2, 'Monthly payment', 'الدفعة الشهرية'),
              ],
            ),
          ),
        ),
        if (p == null)
          Text(
            t(
              'Amounts with up to two decimals, dot or comma, up to 9,999,999.99. The rate runs from 0 to 100 percent with up to two decimals and the payment must be positive.',
              'مبالغ بمنزلتين كحد أقصى بنقطة أو فاصلة حتى 9,999,999.99. المعدل من 0 إلى 100 في المئة بمنزلتين كحد أقصى ويجب أن تكون الدفعة موجبة.',
            ),
          )
        else if (p!.months < 0)
          Text(
            t(
              'This payment never beats the monthly interest of ${money(p!.firstInterestCents)}, so the balance never falls. Raise the payment or check the rate.',
              'هذه الدفعة لا تتجاوز الفائدة الشهرية البالغة ${money(p!.firstInterestCents)} أبداً فلن ينخفض الرصيد. ارفع الدفعة أو راجع المعدل.',
            ),
          )
        else ...[
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(t('Estimate', 'التقدير'), style: style.titleLarge),
                  const SizedBox(height: 12),
                  row(
                    t('Months to pay off', 'أشهر السداد'),
                    '${p!.months}',
                    style,
                  ),
                  row(
                    t('In calendar time', 'بالزمن التقويمي'),
                    yearsMonths(p!.months),
                    style,
                  ),
                  row(
                    t('First month interest', 'فائدة الشهر الأول'),
                    money(p!.firstInterestCents),
                    style,
                  ),
                  row(
                    t('Total paid', 'إجمالي المدفوع'),
                    money(p!.totalCents),
                    style,
                  ),
                  row(
                    t('Total interest', 'إجمالي الفائدة'),
                    money(p!.interestCents),
                    style,
                  ),
                ],
              ),
            ),
          ),
          const Divider(height: 24),
          Text(
            t(
              'Each month adds interest at one twelfth of the annual rate, rounded halves up, then subtracts the payment. The final month takes only what remains, so the totals reflect a smaller last payment.',
              'يضيف كل شهر الفائدة بمقدار اثني عشر جزءاً من المعدل السنوي مقربة والنصف للأعلى ثم يطرح الدفعة. يأخذ الشهر الأخير ما يبقى فقط فتعكس الإجماليات دفعة أخيرة أصغر.',
            ),
          ),
          Text(
            t(
              'Fees, penalties, variable rates and new spending are outside this model. The simulation is an estimate from your inputs, not a statement from the lender.',
              'الرسوم والغرامات والمعدلات المتغيرة والإنفاق الجديد خارج هذا النموذج. المحاكاة تقدير من مدخلاتك وليست كشفاً من المقرض.',
            ),
          ),
        ],
      ],
    );
  }
}
