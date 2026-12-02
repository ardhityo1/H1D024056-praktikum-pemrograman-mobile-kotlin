import 'package:flutter_test/flutter_test.dart';
import 'package:tokokita/model/login.dart';
import 'package:tokokita/model/produk.dart';
import 'package:tokokita/model/registrasi.dart';

void main() {
  group('Login.fromJson', () {
    test('membaca token dan user dari respons sukses', () {
      final login = Login.fromJson({
        'code': 200,
        'status': true,
        'data': {
          'token': 'abc123',
          'user': {'id': 2, 'email': 'admin@admin.com'},
        },
      });

      expect(login.code, 200);
      expect(login.status, isTrue);
      expect(login.token, 'abc123');
      expect(login.userID, 2);
      expect(login.userEmail, 'admin@admin.com');
      expect(login.message, isNull);
    });

    test('membaca pesan error saat login gagal', () {
      final login = Login.fromJson({
        'code': 400,
        'status': false,
        'data': 'Password tidak valid',
      });

      expect(login.status, isFalse);
      expect(login.token, isNull);
      expect(login.userID, isNull);
      expect(login.message, 'Password tidak valid');
    });
  });

  test('Registrasi.fromJson membaca status dan pesan', () {
    final registrasi = Registrasi.fromJson({
      'code': 400,
      'status': false,
      'data': 'Email sudah terdaftar',
    });

    expect(registrasi.status, isFalse);
    expect(registrasi.data, 'Email sudah terdaftar');
  });

  group('Produk.fromJson', () {
    test('membaca harga bertipe integer', () {
      final produk = Produk.fromJson({
        'id': 1,
        'kode_produk': 'KOPI-001',
        'nama_produk': 'Kopi Arabika',
        'harga': 45000,
      });

      expect(produk.id, 1);
      expect(produk.kodeProduk, 'KOPI-001');
      expect(produk.namaProduk, 'Kopi Arabika');
      expect(produk.hargaProduk, 45000);
    });

    test('membaca harga bertipe string dari MySQL', () {
      final produk = Produk.fromJson({
        'id': '7',
        'kode_produk': 'TEH-001',
        'nama_produk': 'Teh Melati',
        'harga': '18000',
      });

      expect(produk.id, 7);
      expect(produk.hargaProduk, 18000);
    });
  });
}
