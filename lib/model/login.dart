class Login {
  final int? code;
  final bool? status;
  final String? token;
  final int? userID;
  final String? userEmail;
  final String? message;

  Login({
    this.code,
    this.status,
    this.token,
    this.userID,
    this.userEmail,
    this.message,
  });

  factory Login.fromJson(Map<String, dynamic> obj) {
    final data = obj['data'];
    final dataMap = data is Map<String, dynamic> ? data : null;
    final user = dataMap != null && dataMap['user'] is Map
        ? dataMap['user'] as Map
        : null;

    return Login(
      code: _toInt(obj['code']),
      status: obj['status'] as bool?,
      token: dataMap?['token'] as String?,
      userID: _toInt(user?['id']),
      userEmail: user?['email'] as String?,
      message: data is String ? data : null,
    );
  }

  static int? _toInt(dynamic value) {
    if (value is int) return value;
    return int.tryParse('$value');
  }
}
