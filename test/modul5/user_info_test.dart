import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tokokita/helpers/user_info.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('token tersimpan dan terbaca', () async {
    await UserInfo().setToken('token-abc');

    expect(await UserInfo().getToken(), 'token-abc');
  });

  test('userID tersimpan dan terbaca', () async {
    await UserInfo().setUserID(2);

    expect(await UserInfo().getUserID(), 2);
  });

  test('logout menghapus token dan userID', () async {
    await UserInfo().setToken('token-abc');
    await UserInfo().setUserID(2);

    await UserInfo().logout();

    expect(await UserInfo().getToken(), isNull);
    expect(await UserInfo().getUserID(), isNull);
  });
}
