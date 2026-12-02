import 'dart:convert';

import 'package:tokokita/helpers/api.dart';
import 'package:tokokita/helpers/api_url.dart';
import 'package:tokokita/helpers/app_exception.dart';
import 'package:tokokita/model/login.dart';

class LoginBloc {
  static Future<Login> login({String? email, String? password}) async {
    final apiUrl = ApiUrl.login;
    final body = {'email': email, 'password': password};

    final response = await Api().post(apiUrl, body);
    final jsonObj = json.decode(response.body) as Map<String, dynamic>;
    final login = Login.fromJson(jsonObj);

    if (login.status != true) {
      throw BadRequestException(login.message ?? 'Login gagal');
    }
    return login;
  }
}
