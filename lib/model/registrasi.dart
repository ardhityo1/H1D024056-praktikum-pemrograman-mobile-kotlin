class Registrasi {
  final int? code;
  final bool? status;
  final String? data;

  Registrasi({this.code, this.status, this.data});

  factory Registrasi.fromJson(Map<String, dynamic> obj) {
    return Registrasi(
      code: obj['code'] is int
          ? obj['code'] as int
          : int.tryParse('${obj['code']}'),
      status: obj['status'] as bool?,
      data: obj['data'] as String?,
    );
  }
}
