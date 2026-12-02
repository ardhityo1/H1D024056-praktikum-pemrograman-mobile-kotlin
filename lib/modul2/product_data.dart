class Product {
  final String name;
  final int price;
  final String description;

  const Product({
    required this.name,
    required this.price,
    this.description = '',
  });

  String get formattedPrice => formatRupiah(price);
}

String? validateProductName(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'Nama produk wajib diisi';
  }
  return null;
}

String? validateProductPrice(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'Harga wajib diisi';
  }
  final price = int.tryParse(value.trim());
  if (price == null) {
    return 'Harga harus berupa angka';
  }
  if (price <= 0) {
    return 'Harga harus lebih dari 0';
  }
  return null;
}

String formatRupiah(int value) {
  final digits = value.abs().toString();
  final buffer = StringBuffer();
  for (var i = 0; i < digits.length; i++) {
    final remaining = digits.length - i;
    buffer.write(digits[i]);
    if (remaining > 1 && remaining % 3 == 1) {
      buffer.write('.');
    }
  }
  final sign = value < 0 ? '-' : '';
  return 'Rp $sign$buffer';
}

const contohProduk = [
  Product(
    name: 'Kopi Arabika Gayo',
    price: 45000,
    description: 'Biji kopi single origin dari dataran tinggi Gayo, Aceh.',
  ),
  Product(
    name: 'Teh Melati',
    price: 18000,
    description: 'Teh wangi melati yang cocok diseduh hangat maupun dingin.',
  ),
  Product(
    name: 'Keripik Pisang',
    price: 12000,
    description: 'Camilan renyah dari pisang pilihan dengan rasa gurih manis.',
  ),
];
