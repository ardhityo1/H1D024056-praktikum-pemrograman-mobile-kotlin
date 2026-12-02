import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tokokita/modul2/modul2_home_page.dart';

void main() {
  testWidgets('halaman modul 2 menampilkan menu widget', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: Modul2HomePage()));
    await tester.pumpAndSettle();

    expect(find.text('Modul 2 - Widget dan Desain'), findsOneWidget);
    expect(find.text('Hello World'), findsOneWidget);
    expect(find.text('Form Produk'), findsOneWidget);
    expect(find.text('Daftar Produk'), findsOneWidget);
  });
}
