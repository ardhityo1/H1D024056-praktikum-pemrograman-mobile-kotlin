import 'dart:convert';

import 'package:tokokita/helpers/api.dart';
import 'package:tokokita/helpers/api_url.dart';
import 'package:tokokita/helpers/app_exception.dart';
import 'package:tokokita/model/produk.dart';

class ProdukBloc {
  static Future<List<Produk>> getProduks() async {
    final response = await Api().get(ApiUrl.listProduk);
    final jsonObj = json.decode(response.body) as Map<String, dynamic>;

    if (jsonObj['status'] != true) {
      throw FetchDataException('${jsonObj['data']}');
    }

    final listProduk = jsonObj['data'] as List<dynamic>;
    return listProduk
        .map((item) => Produk.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  static Future<bool> addProduk({Produk? produk}) async {
    final body = {
      'kode_produk': produk!.kodeProduk,
      'nama_produk': produk.namaProduk,
      'harga': produk.hargaProduk.toString(),
    };

    final response = await Api().post(ApiUrl.createProduk, body);
    final jsonObj = json.decode(response.body) as Map<String, dynamic>;
    if (jsonObj['status'] != true) {
      throw BadRequestException('${jsonObj['data']}');
    }
    return true;
  }

  static Future<bool> updateProduk({required Produk produk}) async {
    final body = {
      'kode_produk': produk.kodeProduk,
      'nama_produk': produk.namaProduk,
      'harga': produk.hargaProduk.toString(),
    };

    final response = await Api().post(ApiUrl.updateProduk(produk.id!), body);
    final jsonObj = json.decode(response.body) as Map<String, dynamic>;
    if (jsonObj['status'] != true) {
      throw BadRequestException('${jsonObj['data']}');
    }
    return true;
  }

  static Future<bool> deleteProduk({int? id}) async {
    final response = await Api().delete(ApiUrl.deleteProduk(id!));
    final jsonObj = json.decode(response.body) as Map<String, dynamic>;
    if (jsonObj['status'] != true) {
      throw BadRequestException('${jsonObj['data']}');
    }
    return true;
  }
}
