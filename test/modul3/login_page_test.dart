import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tokokita/modul3/about_page.dart';
import 'package:tokokita/modul3/home_page.dart';
import 'package:tokokita/modul3/login_page.dart';
import 'package:tokokita/modul3/user_info.dart';

Widget _app() {
  return MaterialApp(
    initialRoute: '/login',
    routes: {
      '/login': (_) => const LoginPage(),
      '/home': (_) => const HomePage(),
      '/about': (_) => const AboutPage(),
    },
  );
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('login menampilkan validasi saat field kosong', (tester) async {
    await tester.pumpWidget(_app());
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('loginButton')));
    await tester.pumpAndSettle();

    expect(find.text('Username wajib diisi'), findsOneWidget);
    expect(find.text('Password wajib diisi'), findsOneWidget);
  });

  testWidgets('login admin berhasil dan membuka home', (tester) async {
    await tester.pumpWidget(_app());
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byKey(const Key('usernameField')),
      'admin',
    );
    await tester.enterText(
      find.byKey(const Key('passwordField')),
      'admin',
    );
    await tester.tap(find.byKey(const Key('loginButton')));
    await tester.pumpAndSettle();

    expect(find.text('Anda berhasil login'), findsOneWidget);

    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();

    expect(find.text('Selamat datang, admin'), findsOneWidget);
    expect(await UserInfo.loadUsername(), 'admin');
  });

  testWidgets('login gagal menampilkan pesan error', (tester) async {
    await tester.pumpWidget(_app());
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byKey(const Key('usernameField')),
      'admin',
    );
    await tester.enterText(
      find.byKey(const Key('passwordField')),
      'salah',
    );
    await tester.tap(find.byKey(const Key('loginButton')));
    await tester.pumpAndSettle();

    expect(find.text('Username atau password salah'), findsOneWidget);
    expect(find.text('Selamat datang, admin'), findsNothing);
  });
}
