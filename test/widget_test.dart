import 'package:flutter_test/flutter_test.dart';
import 'package:tindajuan_app/main.dart';

void main() {
  testWidgets('TindaJuan shell renders dashboard', (tester) async {
    await tester.pumpWidget(const TindaJuanApp());

    expect(find.text('TindaJuan'), findsOneWidget);
    expect(find.text('Benta today'), findsOneWidget);
    expect(find.text('Saved sa device'), findsOneWidget);
  });
}
