import 'package:flutter_test/flutter_test.dart';
import 'package:tokokita/modul2/product_data.dart';

void main() {
  group('validateProductName', () {
    test('menolak nama kosong', () {
      expect(validateProductName(null), 'Nama produk wajib diisi');
      expect(validateProductName('   '), 'Nama produk wajib diisi');
    });

    test('menerima nama yang valid', () {
      expect(validateProductName('Kopi Arabika'), isNull);
    });
  });

  group('validateProductPrice', () {
    test('menolak harga kosong', () {
      expect(validateProductPrice(null), 'Harga wajib diisi');
      expect(validateProductPrice(''), 'Harga wajib diisi');
    });

    test('menolak harga bukan angka', () {
      expect(validateProductPrice('abc'), 'Harga harus berupa angka');
    });

    test('menolak harga nol atau negatif', () {
      expect(validateProductPrice('0'), 'Harga harus lebih dari 0');
      expect(validateProductPrice('-5000'), 'Harga harus lebih dari 0');
    });

    test('menerima harga valid', () {
      expect(validateProductPrice('25000'), isNull);
    });
  });

  group('formatRupiah', () {
    test('menambahkan pemisah ribuan', () {
      expect(formatRupiah(25000), 'Rp 25.000');
      expect(formatRupiah(1500000), 'Rp 1.500.000');
    });

    test('menampilkan nol', () {
      expect(formatRupiah(0), 'Rp 0');
    });
  });

  test('Product menyimpan data dan format harga', () {
    const product = Product(
      name: 'Kopi Arabika',
      price: 25000,
      description: 'Kopi lokal Gayo',
    );

    expect(product.name, 'Kopi Arabika');
    expect(product.formattedPrice, 'Rp 25.000');
  });

  test('daftar produk contoh memiliki tiga produk', () {
    expect(contohProduk, hasLength(3));
    expect(contohProduk.first.name, isNotEmpty);
  });
}
