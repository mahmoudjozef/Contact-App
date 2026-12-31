import 'package:contact_app/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  for (final width in [280.0, 390.0, 768.0, 1200.0]) {
    testWidgets('Contact flow fits width $width', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = Size(width, 650);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(const ContactApp());
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 350));
      expect(find.text('There is No Contacts Added Here'), findsOneWidget);
      expect(tester.takeException(), isNull);

      await tester.tap(find.byTooltip('Add contact'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      final inputs = find.byType(TextField);
      await tester.enterText(inputs.at(0), 'Demo Contact');
      await tester.enterText(inputs.at(1), 'demo@example.com');
      await tester.enterText(inputs.at(2), '01234567890');
      FocusManager.instance.primaryFocus?.unfocus();
      await tester.pump();
      await tester.ensureVisible(find.text('Add User'));
      await tester.pump();
      await tester.tap(find.text('Add User'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.text('Demo Contact'), findsOneWidget);
      expect(tester.takeException(), isNull);

      await tester.tap(find.text('Delete'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 350));
      expect(find.text('There is No Contacts Added Here'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}
