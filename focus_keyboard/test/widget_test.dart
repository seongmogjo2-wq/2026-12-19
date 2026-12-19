import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:focus_keyboard/main.dart';

void main() {
  testWidgets('포커스 이동', (tester) async {
    await tester.pumpWidget(MaterialApp(home: FocusKeyboard()));
    final focus1 = tester.widget<TextField>(find.byType(TextField).at(0)).focusNode!;
    final focus2 = tester.widget<TextField>(find.byType(TextField).at(1)).focusNode!;
    expect(tester.testTextInput.isVisible, false);

    await tester.tap(find.text('입력칸 1로 이동'));
    await tester.pump();
    expect(focus1.hasFocus, true);
    expect(tester.testTextInput.isVisible, true);

    await tester.tap(find.text('입력칸 2로 이동'));
    await tester.pump();
    expect(focus1.hasFocus, false);
    expect(focus2.hasFocus, true);

    await tester.tap(find.text('키보드 내리기'));
    await tester.pump();
    expect(focus2.hasFocus, false);
    expect(tester.testTextInput.isVisible, false);
  });
}
