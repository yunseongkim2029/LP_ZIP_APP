// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:lp_zip_app/main.dart';
import 'package:lp_zip_app/presentation/screens/auth/login_screen.dart';

void main() {
  testWidgets('LoginScreen shows social login buttons',
      (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that our app starts on the LoginScreen.
    expect(find.byType(LoginScreen), findsOneWidget);
    expect(find.byType(Scaffold), findsOneWidget);

    // Verify that the welcome text is present.
    expect(find.text('LPZip에 오신 것을 환영합니다!'), findsOneWidget);

    // Verify that all social login buttons are present.
    expect(find.widgetWithText(ElevatedButton, 'Kakao로 시작하기'), findsOneWidget);
    expect(
        find.widgetWithText(ElevatedButton, '네이버로 시작하기'), findsOneWidget);
    expect(find.widgetWithText(ElevatedButton, 'Google로 시작하기'),
        findsOneWidget);
    expect(
        find.widgetWithText(ElevatedButton, 'Apple로 시작하기'), findsOneWidget);
  });
}
