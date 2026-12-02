class AppException implements Exception {
  final String? _message;
  final String? _prefix;

  AppException([this._message, this._prefix]);

  String get message => '$_prefix$_message';

  String? get detail => _message;

  @override
  String toString() => message;
}

class FetchDataException extends AppException {
  FetchDataException([String? message])
      : super(message, 'Error During Communication: ');
}

class BadRequestException extends AppException {
  BadRequestException([String? message]) : super(message, 'Invalid Request: ');
}

class UnauthorisedException extends AppException {
  UnauthorisedException([String? message]) : super(message, 'Unauthorised: ');
}

class UnprocessableEntityException extends AppException {
  UnprocessableEntityException([String? message])
      : super(message, 'Unprocessable Entity: ');
}

class InvalidInputException extends AppException {
  InvalidInputException([String? message]) : super(message, 'Invalid Input: ');
}

String pesanError(Object error) {
  if (error is AppException) {
    return error.detail ?? error.message;
  }
  return 'Terjadi kesalahan, silahkan coba lagi';
}
