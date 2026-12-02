import 'dart:convert';

import 'package:tokokita/helpers/api.dart';
import 'package:tokokita/helpers/api_url.dart';
import 'package:tokokita/helpers/app_exception.dart';
import 'package:tokokita/model/registrasi.dart';

class RegistrasiBloc {
  static Future<Registrasi> registrasi({
    String? nama,
    String? email,
    String? password,
  }) async {
    final apiUrl = ApiUrl.registrasi;
    final body = {'nama': nama, 'email': email, 'password': password};

    final response = await Api().post(apiUrl, body);
    final jsonObj = json.decode(response.body) as Map<String, dynamic>;
    final registrasi = Registrasi.fromJson(jsonObj);

    if (registrasi.status != true) {
      throw BadRequestException(registrasi.data ?? 'Registrasi gagal');
    }
    return registrasi;
  }
}
