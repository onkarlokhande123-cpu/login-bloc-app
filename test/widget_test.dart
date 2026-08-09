import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:login_bloc_app/main.dart';

void main() {
  testWidgets(
      'Login screen shows email field, password field, and Login button',
          (WidgetTester tester) async {
        await tester.pumpWidget(const LoginApp());

        expect(find.text('Email'), findsOneWidget);
        expect(find.text('Password'), findsOneWidget);
        expect(find.widgetWithText(ElevatedButton, 'Login'), findsOneWidget);
      });
}