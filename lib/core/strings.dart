/// UI strings. Locale tables hold every user-visible string (no hardcoded UI text).
const kLocales = ['en', 'ar'];
const localeNames = {'en': 'English', 'ar': 'العربية'};

class S {
  S(this.code);
  final String code;
  bool get rtl => code == 'ar';
  String t(String k) => _tables[code]?[k] ?? _tables['en']![k] ?? k;
  String f(String k, Map<String, Object> v) {
    var s = t(k);
    v.forEach((a, b) => s = s.replaceAll('{$a}', '$b'));
    return s;
  }

  static Set<String> debugKeys(String l) => _tables[l]!.keys.toSet();

  static const _tables = {'en': _en, 'ar': _ar};

  static const _en = {
    'app_name': 'Debt Payoff Planner',
    'tab_course': 'Course',
    'tab_calc': 'Calculator',
    'tab_settings': 'Settings',
    'course_title': 'Payoff maths',
    'course_intro': 'Eight original worked lessons. Sample figures only; lenders set real terms.',
    'lesson': 'Lesson',
    'practice': 'Practice',
    'show_answer': 'Show answer',
    'mark_done': 'Mark lesson as done',
    'done_count': 'lessons done',
    'language': 'Language',
    'privacy': 'Privacy',
    'privacy_note':
        'Everything stays on this phone. No account and no sign-up.',
    'disclaimer': 'Month-by-month simulation in exact hundredths: interest first at one twelfth of the annual rate, then the payment, with a smaller final payment. Fees, variable rates and new spending excluded.',
    'ar_note': 'The Arabic text has not yet been reviewed by a native speaker.',
    'l1_t': 'A closed payoff example',
    'l1_b': 'A balance of 12,000.00 in a two-decimal currency at a sample 18.00 per cent annual rate with 400.00 paid each month. Interest accrues monthly at one twelfth of the annual rate. This planner simulates month by month in exact hundredths and reports the months and the total paid. Every figure is editable.',
    'l1_q': 'Monthly rate of an 18 per cent annual rate?',
    'l1_a': '1.5 per cent: 18 divided by 12.',
    'l2_t': 'Interest accrues before the payment',
    'l2_b': 'Each month the balance grows by the interest first, then the payment comes off. Interest on 12,000.00 at 1.5 per cent is 180.00, so a 400.00 payment reduces the balance by 220.00. The planner rounds each month to the hundredth, halves up, like a statement.',
    'l2_q': 'Interest on 12,000.00 at 1.5 per cent monthly?',
    'l2_a': '180.00.',
    'l3_t': 'A payment can be too small',
    'l3_b': 'If the payment never beats the monthly interest, the balance never falls. At 1.5 per cent on 12,000.00, any payment of 180.00 or less makes no progress; the planner says so instead of inventing a schedule.',
    'l3_q': 'Payment 150 on a 12,000 balance at 1.5 per cent monthly. Result?',
    'l3_a': 'No payoff: the payment is below the 180 interest.',
    'l4_t': 'The last payment is smaller',
    'l4_b': 'The simulation stops when a payment would overpay: the final month needs only the remaining balance plus that month\'s interest. Totals reflect the real, smaller last payment, not a full one.',
    'l4_q': 'Balance 100 at 1 per cent, payment 150. Final payment?',
    'l4_a': '101.00: balance plus the last month\'s interest.',
    'l5_t': 'Total interest is the honest cost',
    'l5_b': 'The total paid minus the original balance is the interest cost of the debt. Stretching the same balance over smaller payments grows that cost; the planner shows both the months and the total interest so the trade-off stays visible.',
    'l5_q': 'Which costs more interest: fast or slow payoff?',
    'l5_a': 'Slow: more months of interest accrue.',
    'l6_t': 'Rates are editable assumptions',
    'l6_b': 'Lenders set their own rates and they change; the sample 18.00 per cent is only a placeholder. Read the real agreement and edit the annual rate. A difference of a few points changes months and totals noticeably.',
    'l6_q': 'Does the planner know your real rate?',
    'l6_a': 'No. Enter the rate from your agreement.',
    'l7_t': 'What the model leaves out',
    'l7_b': 'Fees, penalties, variable rates, minimum-payment rules, compounding other than monthly and new spending are outside the model. The simulation is an estimate from your inputs, useful for planning, not a statement from the lender.',
    'l7_q': 'Does the planner model fees or new spending?',
    'l7_a': 'No. Fees and new spending are outside this model.',
    'l8_t': 'Small raises shorten the wait',
    'l8_b': 'Adding even a little to the monthly payment cuts both months and interest, because every extra hundredth goes to principal. Use the planner to compare two payments side by side and keep the difference visible.',
    'l8_q': 'Payment 400 versus 500 on the same debt. Effect?',
    'l8_a': 'The 500 path finishes sooner and pays less interest.',
  };

  static const _ar = {
    'app_name': 'مخطط سداد الدين',
    'tab_course': 'الدورة',
    'tab_calc': 'الحاسبة',
    'tab_settings': 'الإعدادات',
    'course_title': 'حساب السداد',
    'course_intro': 'ثمانية دروس أصلية محلولة. أرقام مثال فقط والمقرضون يحددون الشروط الحقيقية.',
    'lesson': 'الدرس',
    'practice': 'تدريب',
    'show_answer': 'أظهر الجواب',
    'mark_done': 'علّم الدرس كمنجز',
    'done_count': 'دروس منجزة',
    'language': 'اللغة',
    'privacy': 'الخصوصية',
    'privacy_note': 'كل شيء يبقى على هذا الهاتف. بلا حساب وبلا تسجيل.',
    'disclaimer': 'محاكاة شهراً بشهر بأجزاء مئة دقيقة: الفائدة أولاً بمقدار اثني عشر جزءاً من المعدل السنوي ثم الدفعة مع دفعة أخيرة أصغر. الرسوم والمعدلات المتغيرة والإنفاق الجديد مستثناة.',
    'ar_note': 'النص العربي لم يراجعه بعد متحدث أصلي.',
    'l1_t': 'مثال سداد مغلق',
    'l1_b': 'رصيد \u202a12\u202c,\u202a000.00\u202c بعملة من منزلتين بمعدل سنوي مثال \u202a18.00\u202c في المئة ودفعة \u202a400.00\u202c شهرية. تتراكم الفائدة شهرياً بمقدار اثني عشر جزءاً من المعدل السنوي. يحاكي المخطط شهراً بشهر بأجزاء مئة دقيقة ويعرض الأشهر والإجمالي المدفوع. كل الأرقام قابلة للتعديل.',
    'l1_q': 'ما المعدل الشهري لمعدل سنوي \u202a18\u202c في المئة؟',
    'l1_a': '\u202a1.5\u202c في المئة أي \u202a18\u202c على \u202a12\u202c.',
    'l2_t': 'الفائدة تتراكم قبل الدفعة',
    'l2_b': 'كل شهر يكبر الرصيد بالفائدة أولاً ثم تنقص الدفعة. فائدة \u202a12\u202c,\u202a000.00\u202c بنسبة \u202a1.5\u202c في المئة هي \u202a180.00\u202c لذا تخفض دفعة \u202a400.00\u202c الرصيد \u202a220.00\u202c. يقرب المخطط كل شهر إلى الجزء من مئة والنصف للأعلى مثل كشف الحساب.',
    'l2_q': 'فائدة \u202a12\u202c,\u202a000.00\u202c بنسبة \u202a1.5\u202c في المئة شهرية؟',
    'l2_a': '\u202a180.00\u202c.',
    'l3_t': 'قد تكون الدفعة صغيرة جداً',
    'l3_b': 'إن لم تتجاوز الدفعة الفائدة الشهرية أبداً لن ينخفض الرصيد. عند \u202a1.5\u202c في المئة على \u202a12\u202c,\u202a000.00\u202c أي دفعة \u202a180.00\u202c أو أقل لا تحقق تقدماً، ويقول المخطط ذلك بدل اختلاق جدول.',
    'l3_q': 'دفعة \u202a150\u202c على رصيد \u202a12\u202c,\u202a000\u202c بنسبة \u202a1.5\u202c في المئة شهرية. ما النتيجة؟',
    'l3_a': 'لا سداد: الدفعة دون فائدة الـ \u202a180\u202c.',
    'l4_t': 'الدفعة الأخيرة أصغر',
    'l4_b': 'تتوقف المحاكاة عندما تدفع الدفعة أكثر من اللازم: يحتاج الشهر الأخير الرصيد المتبقي وفائدة ذلك الشهر فقط. يعكس الإجمالي الدفعة الأخيرة الحقيقية الأصغر لا دفعة كاملة.',
    'l4_q': 'رصيد \u202a100\u202c بنسبة \u202a1\u202c في المئة ودفعة \u202a150\u202c. ما الدفعة الأخيرة؟',
    'l4_a': '\u202a101.00\u202c أي الرصيد وفائدة الشهر الأخير.',
    'l5_t': 'إجمالي الفائدة هو الكلفة الصادقة',
    'l5_b': 'إجمالي المدفوع ناقص الرصيد الأصلي هو كلفة فائدة الدين. إطالة نفس الرصيد بدفعات أصغر تزيد تلك الكلفة، ويعرض المخطط الأشهر وإجمالي الفائدة معاً ليبقى المقايضة مرئية.',
    'l5_q': 'أيهما يكلف فائدة أكثر: السداد السريع أم البطيء؟',
    'l5_a': 'البطيء: تتراكم فائدة أشهر أكثر.',
    'l6_t': 'المعدلات افتراضات قابلة للتعديل',
    'l6_b': 'يحدد المقرضون معدلاتهم وتتغير؛ المثال \u202a18.00\u202c في المئة مجرد عنصر نائب. اقرأ الاتفاقية الحقيقية وعدل المعدل السنوي. فرق بضع نقاط يغير الأشهر والإجماليات بوضوح.',
    'l6_q': 'هل يعرف المخطط معدلك الحقيقي؟',
    'l6_a': 'لا، أدخل المعدل من اتفاقيتك.',
    'l7_t': 'ما يتركه النموذج',
    'l7_b': 'الرسوم والغرامات والمعدلات المتغيرة وقواعد الحد الأدنى للدفع والتراكم غير الشهري والإنفاق الجديد خارج النموذج. المحاكاة تقدير من مدخلاتك يفيد للتخطيط وليست كشفاً من المقرض.',
    'l7_q': 'هل ينمذج المخطط الرسوم أو الإنفاق الجديد؟',
    'l7_a': 'لا، الرسوم والإنفاق الجديد خارج هذا النموذج.',
    'l8_t': 'الزيادات الصغيرة تقصر الانتظار',
    'l8_b': 'حتى إضافة قليلة للدفعة الشهرية تخفض الأشهر والفائدة لأن كل جزء إضافي يذهب للأصل. استخدم المخطط لمقارنة دفعتين جنباً إلى جنب وإبقاء الفرق مرئياً.',
    'l8_q':
        'دفعة \u202a400\u202c مقابل \u202a500\u202c على نفس الدين. ما الأثر؟',
    'l8_a': 'مسار الـ \u202a500\u202c ينتهي أبكر ويدفع فائدة أقل.',
  };
}
