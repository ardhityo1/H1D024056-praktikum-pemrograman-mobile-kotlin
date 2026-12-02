import 'package:flutter_test/flutter_test.dart';
import 'package:tokokita/helpers/api_url.dart';

void main() {
  test('baseUrl menggunakan alamat emulator Android', () {
    expect(ApiUrl.baseUrl, 'http://10.0.2.2/toko-api/public');
  });

  test('endpoint registrasi dan login', () {
    expect(ApiUrl.registrasi, '${ApiUrl.baseUrl}/registrasi');
    expect(ApiUrl.login, '${ApiUrl.baseUrl}/login');
  });

  test('endpoint produk', () {
    expect(ApiUrl.listProduk, '${ApiUrl.baseUrl}/produk');
    expect(ApiUrl.createProduk, '${ApiUrl.baseUrl}/produk');
    expect(ApiUrl.updateProduk(7), '${ApiUrl.baseUrl}/produk/7/update');
    expect(ApiUrl.showProduk(7), '${ApiUrl.baseUrl}/produk/7');
    expect(ApiUrl.deleteProduk(7), '${ApiUrl.baseUrl}/produk/7');
  });
}
