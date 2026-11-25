import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:english_learning/main.dart';

void main() {
  testWidgets('home content is visible and navigation changes pages', (
    tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Good Morning'), findsOneWidget);
    expect(find.text('Start learning'), findsOneWidget);
    expect(find.text('Vocabulary'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.chat_bubble_outline_rounded));
    await tester.pumpAndSettle();

    expect(find.text('Chatbot'), findsOneWidget);
    expect(
      find.text('Practice English through a conversation.'),
      findsOneWidget,
    );
  });
}
