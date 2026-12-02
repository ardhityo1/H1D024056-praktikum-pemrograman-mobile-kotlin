import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:tokokita/helpers/api.dart';
import 'package:tokokita/helpers/app_exception.dart';

void main() {
  test('status 200 mengembalikan response', () {
    final response = http.Response('{"code":200}', 200);

    expect(Api.returnResponse(response), same(response));
  });

  test('status 400 melempar BadRequestException', () {
    expect(
      () => Api.returnResponse(http.Response('bad request', 400)),
      throwsA(isA<BadRequestException>()),
    );
  });

  test('status 401 dan 403 melempar UnauthorisedException', () {
    expect(
      () => Api.returnResponse(http.Response('unauthorised', 401)),
      throwsA(isA<UnauthorisedException>()),
    );
    expect(
      () => Api.returnResponse(http.Response('forbidden', 403)),
      throwsA(isA<UnauthorisedException>()),
    );
  });

  test('status 422 melempar InvalidInputException', () {
    expect(
      () => Api.returnResponse(http.Response('invalid', 422)),
      throwsA(isA<InvalidInputException>()),
    );
  });

  test('status 500 dan lainnya melempar FetchDataException', () {
    expect(
      () => Api.returnResponse(http.Response('server error', 500)),
      throwsA(isA<FetchDataException>()),
    );
    expect(
      () => Api.returnResponse(http.Response('not found', 404)),
      throwsA(isA<FetchDataException>()),
    );
  });
}
