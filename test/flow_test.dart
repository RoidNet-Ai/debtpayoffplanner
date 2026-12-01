import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:debtpayoffplanner/core/store.dart';
import 'package:debtpayoffplanner/core/strings.dart';
import 'package:debtpayoffplanner/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('calculator defaults, payment change, course, language', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final store = await Store.open();
    tester.view.physicalSize = const Size(1290, 2796);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(DebtPayoffPlanner(store: store));
    await tester.pumpAndSettle();
    // Default sample: 41 months, 16,061.94 total, 4,061.94 interest.
    await tester.drag(find.byType(ListView).first, const Offset(0, -1000));
    await tester.pumpAndSettle();
    expect(find.text('41'), findsWidgets);
    expect(find.text('16061.94'), findsOneWidget);
    expect(find.text('4061.94'), findsOneWidget);
    expect(find.text('180.00'), findsOneWidget);
    // A 600 payment: 24 months and 14,373.93 total.
    await tester.enterText(find.byKey(const ValueKey('input2')), '600');
    await tester.pumpAndSettle();
    expect(find.text('24'), findsWidgets);
    expect(find.text('14373.93'), findsOneWidget);
    // Course tab.
    await tester.tap(find.text('Course'));
    await tester.pumpAndSettle();
    await tester.tap(find.text(S('en').t('show_answer')).first);
    await tester.pumpAndSettle();
    expect(find.text(S('en').t('l1_a')), findsOneWidget);
    await tester.tap(find.byType(Checkbox).first);
    await tester.pumpAndSettle();
    expect(store.done, {'l1'});
    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    await tester.tap(find.text(localeNames['ar']!));
    await tester.pumpAndSettle();
    expect(find.text(S('ar').t('tab_course')), findsWidgets);
    expect(find.text(S('ar').t('app_name')), findsOneWidget);
  });
}
