import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:key_lifting_state/main.dart';

void main() {
  testWidgets('순서 바꾸기', (tester) async {
    await tester.pumpWidget(MaterialApp(home: KeyState()));

    await tester.tap(find.text('버튼 1: 0').first);
    await tester.pump();
    await tester.tap(find.text('버튼 1: 0').first);
    await tester.pump();
    await tester.tap(find.text('버튼 1: 0').first);
    await tester.pump();
    expect(find.text('버튼 1: 1'), findsNWidgets(3));

    await tester.tap(find.text('순서 바꾸기'));
    await tester.pump();
    final texts = tester
        .widgetList<Text>(find.textContaining('버튼'))
        .map((text) => text.data)
        .toList();
    expect(texts, [
      '버튼 3: 1', '버튼 2: 0', '버튼 1: 0',
      '버튼 3: 0', '버튼 2: 0', '버튼 1: 1',
      '버튼 3: 0', '버튼 2: 0', '버튼 1: 1',
    ]);
  });
}
