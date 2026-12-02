import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tokokita/modul1/dart_basics_page.dart';

void main() {
  testWidgets('halaman modul 1 menampilkan judul dan sapaan', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: DartBasicsPage()));
    await tester.pumpAndSettle();

    expect(find.text('Modul 1 - Dasar Dart'), findsOneWidget);
    expect(find.text('Halo, Flutter!'), findsOneWidget);
  });
}
