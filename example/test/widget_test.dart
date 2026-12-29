import 'package:ahmnouira_stl_example/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('example app builds and shows concrete widgets', (tester) async {
    await tester.pumpWidget(const ExampleApp());

    expect(find.text('ahmnouira_stl'), findsOneWidget);
    expect(find.text('Save'), findsOneWidget);
    expect(find.text('All'), findsOneWidget);
    expect(find.text('Active'), findsOneWidget);
    expect(find.byType(TextField), findsNothing);
  });
}
