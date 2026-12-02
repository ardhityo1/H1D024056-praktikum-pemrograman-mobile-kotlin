import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import 'app_exception.dart';
import 'user_info.dart';

class Api {
  static const Duration _timeout = Duration(seconds: 15);

  Future<dynamic> post(String url, Map<String, dynamic> data) async {
    final token = await UserInfo().getToken();
    try {
      final response = await http
          .post(
            Uri.parse(url),
            headers: _headers(token),
            body: jsonEncode(data),
          )
          .timeout(_timeout);
      return returnResponse(response);
    } on http.ClientException {
      throw FetchDataException('Tidak dapat terhubung ke server');
    } on TimeoutException {
      throw FetchDataException('Koneksi ke server timeout');
    }
  }

  Future<dynamic> get(String url) async {
    final token = await UserInfo().getToken();
    try {
      final response = await http
          .get(Uri.parse(url), headers: _headers(token))
          .timeout(_timeout);
      return returnResponse(response);
    } on http.ClientException {
      throw FetchDataException('Tidak dapat terhubung ke server');
    } on TimeoutException {
      throw FetchDataException('Koneksi ke server timeout');
    }
  }

  Future<dynamic> delete(String url) async {
    final token = await UserInfo().getToken();
    try {
      final response = await http
          .delete(Uri.parse(url), headers: _headers(token))
          .timeout(_timeout);
      return returnResponse(response);
    } on http.ClientException {
      throw FetchDataException('Tidak dapat terhubung ke server');
    } on TimeoutException {
      throw FetchDataException('Koneksi ke server timeout');
    }
  }

  Map<String, String> _headers(String? token) {
    return {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      if (token != null && token.isNotEmpty) 'Authorization': 'Bearer $token',
    };
  }

  static dynamic returnResponse(http.Response response) {
    switch (response.statusCode) {
      case 200:
        return response;
      case 400:
        throw BadRequestException(response.body);
      case 401:
      case 403:
        throw UnauthorisedException(response.body);
      case 422:
        throw InvalidInputException(response.body);
      case 500:
      default:
        throw FetchDataException(
          'Error occured while Communication with Server with '
          'StatusCode : ${response.statusCode}',
        );
    }
  }
}
