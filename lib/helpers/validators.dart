String? validateNama(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'Nama wajib diisi';
  }
  return null;
}

String? validateEmail(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'Email wajib diisi';
  }
  final email = value.trim();
  final pattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
  if (!pattern.hasMatch(email)) {
    return 'Format email tidak valid';
  }
  return null;
}

String? validatePassword(String? value) {
  if (value == null || value.isEmpty) {
    return 'Password wajib diisi';
  }
  if (value.length < 6) {
    return 'Password minimal 6 karakter';
  }
  return null;
}

String? validatePasswordWajib(String? value) {
  if (value == null || value.isEmpty) {
    return 'Password wajib diisi';
  }
  return null;
}

String? validateNamaProduk(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'Nama produk wajib diisi';
  }
  return null;
}

String? validateKodeProduk(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'Kode produk wajib diisi';
  }
  return null;
}

String? validateHargaProduk(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'Harga wajib diisi';
  }
  final harga = int.tryParse(value.trim());
  if (harga == null) {
    return 'Harga harus berupa angka';
  }
  if (harga <= 0) {
    return 'Harga harus lebih dari 0';
  }
  return null;
}
