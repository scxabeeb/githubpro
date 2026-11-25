import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:githubpro/main.dart';

void main() {
  testWidgets('Login page renders EAU branding and form', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('EAST AFRICA UNIVERSITY'), findsOneWidget);
    expect(find.text('Student Login'), findsOneWidget);
    expect(find.text('LOGIN'), findsOneWidget);
    expect(find.byType(TextFormField), findsNWidgets(2));
    expect(find.image(const AssetImage('assets/logo.png')), findsOneWidget);
  });

  testWidgets('Login validates empty fields', (tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.ensureVisible(find.text('LOGIN'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('LOGIN'));
    await tester.pump();

    expect(
      find.text('Please enter your email or student ID'),
      findsOneWidget,
    );
    expect(find.text('Please enter your password'), findsOneWidget);
  });
}
