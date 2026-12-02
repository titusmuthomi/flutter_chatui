import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:tito_chatui/main.dart';
import 'package:tito_chatui/models/message_model.dart';
import 'package:tito_chatui/models/user_model.dart';
import 'package:tito_chatui/screens/chat_screen.dart';
import 'package:tito_chatui/shared/format.dart';

void main() {
  testWidgets('Home screen shows chats UI', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Chats'), findsOneWidget);
    expect(find.text('Messages'), findsOneWidget);
    expect(find.text('Favourite Contacts'), findsOneWidget);
    expect(find.byKey(const ValueKey('chat_0')), findsOneWidget);
  });

  testWidgets('Tapping a category keeps the selector working',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Groups'));
    await tester.pump();
    expect(find.text('Groups'), findsOneWidget);
  });

  testWidgets('Search filters recent chats', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.byKey(const ValueKey('search_button')));
    await tester.pump();
    await tester.enterText(
        find.byKey(const ValueKey('search_field')), 'zzzz-no-match');
    await tester.pump();
    expect(find.text('No chats found'), findsOneWidget);
    expect(find.byKey(const ValueKey('chat_0')), findsNothing);
  });

  testWidgets('Menu button opens the drawer', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.byIcon(Icons.menu));
    await tester.pumpAndSettle();
    expect(find.text(currentUser.name), findsOneWidget);
  });

  testWidgets('Tapping a recent chat opens that conversation',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.byKey(const ValueKey('chat_0')));
    await tester.pumpAndSettle();

    expect(find.byType(ChatScreen), findsOneWidget);
    expect(find.text(chats[0].sender.name), findsOneWidget);
    expect(find.text(chats[0].text), findsWidgets);
  });

  testWidgets('Tapping a favourite opens that conversation',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.byKey(ValueKey('favourite_${harry.id}')));
    await tester.pumpAndSettle();

    expect(find.byType(ChatScreen), findsOneWidget);
    expect(find.text('Harrison'), findsOneWidget);
  });

  testWidgets('Sending a message adds it and clears the input',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: ChatScreen(user: doreen)));

    await tester.enterText(find.byKey(const ValueKey('message_field')), '  Hello there  ');
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('send_button')));
    await tester.pump();

    expect(find.text('Hello there'), findsOneWidget);
    final field =
        tester.widget<TextField>(find.byKey(const ValueKey('message_field')));
    expect(field.controller!.text, isEmpty);
  });

  testWidgets('Send button is disabled for blank input',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: ChatScreen(user: doreen)));

    IconButton button() =>
        tester.widget(find.byKey(const ValueKey('send_button')));
    expect(button().onPressed, isNull);

    await tester.enterText(find.byKey(const ValueKey('message_field')), '   ');
    await tester.pump();
    expect(button().onPressed, isNull);

    await tester.enterText(find.byKey(const ValueKey('message_field')), 'hi');
    await tester.pump();
    expect(button().onPressed, isNotNull);
  });

  testWidgets('Conversation without messages shows an empty state',
      (WidgetTester tester) async {
    final stranger = User(id: 99, name: 'Stranger', imageUrl: doreen.imageUrl);
    await tester.pumpWidget(MaterialApp(home: ChatScreen(user: stranger)));
    expect(find.text('No messages yet. Say hi!'), findsOneWidget);
  });

  test('formatTime matches the sample data style', () {
    expect(formatTime(DateTime(2024, 1, 1, 0, 5)), '12:05am');
    expect(formatTime(DateTime(2024, 1, 1, 15, 30)), '3:30pm');
    expect(formatTime(DateTime(2024, 1, 1, 12, 0)), '12:00pm');
  });
}
