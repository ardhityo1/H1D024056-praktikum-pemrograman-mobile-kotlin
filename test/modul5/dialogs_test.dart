import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tokokita/widget/success_dialog.dart';
import 'package:tokokita/widget/warning_dialog.dart';

void main() {
  testWidgets('SuccessDialog menampilkan pesan dan memanggil okClick', (
    tester,
  ) async {
    var okPressed = false;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => ElevatedButton(
              onPressed: () => showDialog<void>(
                context: context,
                builder: (_) => SuccessDialog(
                  description: 'Produk berhasil disimpan',
                  okClick: () => okPressed = true,
                ),
              ),
              child: const Text('Buka'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Buka'));
    await tester.pumpAndSettle();

    expect(find.text('SUKSES'), findsOneWidget);
    expect(find.text('Produk berhasil disimpan'), findsOneWidget);

    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();

    expect(okPressed, isTrue);
    expect(find.text('SUKSES'), findsNothing);
  });

  testWidgets('WarningDialog menampilkan pesan gagal', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => ElevatedButton(
              onPressed: () => showDialog<void>(
                context: context,
                builder: (_) => const WarningDialog(
                  description: 'Login gagal, silahkan coba lagi',
                ),
              ),
              child: const Text('Buka'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Buka'));
    await tester.pumpAndSettle();

    expect(find.text('GAGAL'), findsOneWidget);
    expect(find.text('Login gagal, silahkan coba lagi'), findsOneWidget);

    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();

    expect(find.text('GAGAL'), findsNothing);
  });
}
