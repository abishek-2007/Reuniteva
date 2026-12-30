import 'package:flutter_test/flutter_test.dart';
import 'package:reuniteva/main.dart';

void main() {
  testWidgets('Reuniteva app renders redesigned home screen', (tester) async {
    await tester.pumpWidget(const ReunitevaApp());
    await tester.pumpAndSettle();

    expect(find.text('Reuniteva'), findsOneWidget);
    expect(find.text('Reconnect what matters most'), findsOneWidget);
    expect(find.text('Recent Reports'), findsOneWidget);
    expect(find.text('New Report'), findsOneWidget);
  });
}
