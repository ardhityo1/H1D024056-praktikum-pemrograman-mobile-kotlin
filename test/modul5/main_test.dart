import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tokokita/main.dart';
import 'package:tokokita/ui/login_page.dart';
import 'package:tokokita/ui/produk_page.dart';

void main() {
  testWidgets('tanpa token aplikasi membuka halaman login', (tester) async {
    SharedPreferences.setMockInitialValues({});

    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.byType(LoginPage), findsOneWidget);
    expect(find.byType(ProdukPage), findsNothing);
  });

  testWidgets('dengan token aplikasi membuka daftar produk', (tester) async {
    SharedPreferences.setMockInitialValues({'flutter.token': 'token-abc'});

    await tester.pumpWidget(const MyApp());
    await tester.pump();

    expect(find.byType(ProdukPage), findsOneWidget);
  });
}
