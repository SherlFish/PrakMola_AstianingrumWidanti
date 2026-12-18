import 'package:flutter_test/flutter_test.dart';

import 'package:utp_astianingrumwidanti_mola/main.dart';

void main() {
  testWidgets('Halaman kotak masuk tampil', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Telusuri di email'), findsOneWidget);
    expect(find.text('Tulis'), findsOneWidget);
  });
}
