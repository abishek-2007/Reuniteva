import 'package:flutter_test/flutter_test.dart';
import 'package:reuniteva/main.dart';

void main() {
  testWidgets('Reuniteva app renders home screen title', (tester) async {
    await tester.pumpWidget(const ReunitevaApp());
    await tester.pumpAndSettle();

    expect(find.text('Reuniteva'), findsOneWidget);
    expect(find.text('Reuniteva Workspace'), findsOneWidget);
  });
}
