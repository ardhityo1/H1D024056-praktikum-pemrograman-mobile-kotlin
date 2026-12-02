import 'package:flutter_test/flutter_test.dart';
import 'package:tokokita/helpers/validators.dart';

void main() {
  group('validateNama', () {
    test('menolak nama kosong', () {
      expect(validateNama(null), 'Nama wajib diisi');
      expect(validateNama('   '), 'Nama wajib diisi');
    });

    test('menerima nama valid', () {
      expect(validateNama('Administrator'), isNull);
    });
  });

  group('validateEmail', () {
    test('menolak email kosong', () {
      expect(validateEmail(null), 'Email wajib diisi');
    });

    test('menolak format email salah', () {
      expect(validateEmail('admin'), 'Format email tidak valid');
      expect(validateEmail('admin@'), 'Format email tidak valid');
    });

    test('menerima email valid', () {
      expect(validateEmail('admin@admin.com'), isNull);
    });
  });

  group('validatePassword', () {
    test('menolak password kosong', () {
      expect(validatePassword(null), 'Password wajib diisi');
    });

    test('menolak password kurang dari 6 karakter', () {
      expect(validatePassword('abc'), 'Password minimal 6 karakter');
    });

    test('menerima password valid', () {
      expect(validatePassword('rahasia123'), isNull);
    });
  });

  group('validateNamaProduk', () {
    test('menolak nama produk kosong', () {
      expect(validateNamaProduk(null), 'Nama produk wajib diisi');
      expect(validateNamaProduk('  '), 'Nama produk wajib diisi');
    });

    test('menerima nama produk valid', () {
      expect(validateNamaProduk('Kopi Arabika'), isNull);
    });
  });

  group('validateKodeProduk', () {
    test('menolak kode kosong', () {
      expect(validateKodeProduk(null), 'Kode produk wajib diisi');
      expect(validateKodeProduk('  '), 'Kode produk wajib diisi');
    });

    test('menerima kode valid', () {
      expect(validateKodeProduk('KOPI-001'), isNull);
    });
  });

  group('validateHargaProduk', () {
    test('menolak harga kosong', () {
      expect(validateHargaProduk(null), 'Harga wajib diisi');
    });

    test('menolak harga bukan angka', () {
      expect(validateHargaProduk('gratis'), 'Harga harus berupa angka');
    });

    test('menolak harga nol atau negatif', () {
      expect(validateHargaProduk('0'), 'Harga harus lebih dari 0');
      expect(validateHargaProduk('-1000'), 'Harga harus lebih dari 0');
    });

    test('menerima harga valid', () {
      expect(validateHargaProduk('45000'), isNull);
    });
  });
}
