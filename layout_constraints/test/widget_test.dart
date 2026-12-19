import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:layout_constraints/main.dart';

void main() {
  testWidgets('박스 크기', (tester) async {
    await tester.pumpWidget(MaterialApp(home: Constraint()));
    final boxes = find.descendant(
      of: find.byType(Column),
      matching: find.byType(Container),
    );
    expect(tester.getSize(boxes.at(0)).width, 300);
    expect(tester.getSize(boxes.at(1)).width, 100);
    expect(tester.getSize(boxes.at(5)).width, 100);
    expect(tester.takeException(), null);
  });

  testWidgets('부모 줄이기', (tester) async {
    await tester.pumpWidget(MaterialApp(home: Constraint()));
    await tester.tapAt(tester.getTopLeft(find.byType(Slider)) + Offset(30, 24));
    await tester.pump();
    expect('${tester.takeException()}', contains('overflowed'));

    final boxes = find.descendant(
      of: find.byType(Column),
      matching: find.byType(Container),
    );
    expect(tester.getSize(boxes.at(2)).width, 100);
    expect(tester.getSize(boxes.at(5)).width, lessThan(80));
  });
}
