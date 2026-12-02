import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tokokita/ui/login_page.dart';
import 'package:tokokita/ui/produk_form.dart';
import 'package:tokokita/ui/registrasi_page.dart';

void main() {
  testWidgets('login menampilkan validasi saat field kosong', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginPage()));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('loginButton')));
    await tester.pumpAndSettle();

    expect(find.text('Email wajib diisi'), findsOneWidget);
    expect(find.text('Password wajib diisi'), findsOneWidget);
  });

  testWidgets('registrasi menampilkan validasi saat field kosong', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: RegistrasiPage()));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.byKey(const Key('registrasiButton')));
    await tester.tap(find.byKey(const Key('registrasiButton')));
    await tester.pumpAndSettle();

    expect(find.text('Nama wajib diisi'), findsOneWidget);
    expect(find.text('Email wajib diisi'), findsOneWidget);
    expect(find.text('Password wajib diisi'), findsOneWidget);
  });

  testWidgets('form produk menampilkan validasi saat field kosong', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: ProdukForm()));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('simpanProdukButton')));
    await tester.pumpAndSettle();

    expect(find.text('Kode produk wajib diisi'), findsOneWidget);
    expect(find.text('Nama produk wajib diisi'), findsOneWidget);
    expect(find.text('Harga wajib diisi'), findsOneWidget);
  });
}
