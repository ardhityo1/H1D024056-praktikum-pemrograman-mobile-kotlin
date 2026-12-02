import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tokokita/modul2/produk_form_page.dart';

void main() {
  testWidgets('form menampilkan pesan validasi saat kosong', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: ProdukFormPage()));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Simpan'));
    await tester.pumpAndSettle();

    expect(find.text('Nama produk wajib diisi'), findsOneWidget);
    expect(find.text('Harga wajib diisi'), findsOneWidget);
  });

  testWidgets('form membuka halaman detail setelah data valid', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: ProdukFormPage()));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byKey(const Key('namaProdukField')),
      'Kopi Arabika',
    );
    await tester.enterText(
      find.byKey(const Key('hargaProdukField')),
      '25000',
    );
    await tester.tap(find.text('Simpan'));
    await tester.pumpAndSettle();

    expect(find.text('Detail Produk'), findsOneWidget);
    expect(find.text('Kopi Arabika'), findsOneWidget);
    expect(find.text('Rp 25.000'), findsOneWidget);
  });
}
