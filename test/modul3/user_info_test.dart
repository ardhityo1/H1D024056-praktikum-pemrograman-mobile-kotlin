import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tokokita/modul3/user_info.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('saveUsername menyimpan username ke local storage', () async {
    await UserInfo.saveUsername('admin');

    expect(await UserInfo.loadUsername(), 'admin');
  });

  test('clear menghapus username dari local storage', () async {
    await UserInfo.saveUsername('admin');
    await UserInfo.clear();

    expect(await UserInfo.loadUsername(), isNull);
  });

  test('loadUsername mengembalikan null saat belum ada data', () async {
    expect(await UserInfo.loadUsername(), isNull);
  });

  test('isValidLogin hanya menerima admin/admin', () {
    expect(isValidLogin('admin', 'admin'), isTrue);
    expect(isValidLogin('admin', 'salah'), isFalse);
    expect(isValidLogin('user', 'admin'), isFalse);
    expect(isValidLogin('', ''), isFalse);
  });
}
