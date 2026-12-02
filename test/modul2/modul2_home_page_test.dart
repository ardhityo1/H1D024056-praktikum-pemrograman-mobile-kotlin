import 'package:flutter_test/flutter_test.dart';
import 'package:tokokita/main.dart';

void main() {
  testWidgets('halaman utama menampilkan menu modul 2', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('Modul 2 - Widget dan Desain'), findsOneWidget);
    expect(find.text('Hello World'), findsOneWidget);
    expect(find.text('Form Produk'), findsOneWidget);
    expect(find.text('Daftar Produk'), findsOneWidget);
  });
}
