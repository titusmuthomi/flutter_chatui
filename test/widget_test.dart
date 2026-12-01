import 'package:flutter_test/flutter_test.dart';

import 'package:tito_chatui/main.dart';

void main() {
  testWidgets('Home screen shows chats UI', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Chats'), findsOneWidget);
    expect(find.text('Messages'), findsOneWidget);
    expect(find.text('Favourite Contacts'), findsOneWidget);

    // Selecting another category keeps the selector working.
    await tester.tap(find.text('Groups'));
    await tester.pump();
    expect(find.text('Groups'), findsOneWidget);
  });
}
