import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:changeern/main.dart';

void main() {
  testWidgets('home shows the brand', (tester) async {
    await tester.pumpWidget(const ChangeRoot());
    await tester.pump();
    expect(find.text('CHANGE 2 EARN'), findsWidgets);
    expect(find.text('نحوّل الاستراتيجية إلى نمو ملموس'), findsOneWidget);
  });

  testWidgets('home does not overflow on a phone', (tester) async {
    tester.view.physicalSize = const Size(390, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(const ChangeRoot());
    await tester.pump();
    expect(tester.takeException(), isNull);
  });

  testWidgets('pages scroll inside a short desktop window', (tester) async {
    final errors = <FlutterErrorDetails>[];
    final previous = FlutterError.onError;
    FlutterError.onError = errors.add;
    addTearDown(() => FlutterError.onError = previous);

    tester.view.physicalSize = const Size(1920, 742);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const ChangeRoot());
    await tester.pump();

    expect(errors.where((error) => error.toString().contains('overflowed')), isEmpty);
    expect(tester.takeException(), isNull);
  });
}
