import 'package:flutter_test/flutter_test.dart';
import 'package:tokokita/main.dart';

void main() {
  testWidgets('halaman modul 1 menampilkan judul dan sapaan', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('Modul 1 - Dasar Dart'), findsOneWidget);
    expect(find.text('Halo, Flutter!'), findsOneWidget);
  });
}
