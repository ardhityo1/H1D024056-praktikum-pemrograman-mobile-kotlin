import '../helpers/format.dart';

class Produk {
  int? id;
  String? kodeProduk;
  String? namaProduk;
  int? hargaProduk;

  Produk({this.id, this.kodeProduk, this.namaProduk, this.hargaProduk});

  factory Produk.fromJson(Map<String, dynamic> obj) {
    return Produk(
      id: _toInt(obj['id']),
      kodeProduk: obj['kode_produk'] as String?,
      namaProduk: obj['nama_produk'] as String?,
      hargaProduk: _toInt(obj['harga']),
    );
  }

  String get formattedPrice => formatRupiah(hargaProduk ?? 0);

  static int? _toInt(dynamic value) {
    if (value is int) return value;
    return int.tryParse('$value');
  }
}
