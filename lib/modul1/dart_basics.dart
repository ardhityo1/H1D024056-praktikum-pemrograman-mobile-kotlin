class Student {
  final String name;
  final String nim;

  const Student({required this.name, required this.nim});

  String introduce() => 'Halo, saya $name ($nim).';
}

String greet(String name) => 'Halo, $name!';

int factorial(int n) {
  if (n < 0) {
    throw ArgumentError.value(n, 'n', 'Faktorial hanya untuk bilangan >= 0');
  }
  var result = 1;
  for (var i = 2; i <= n; i++) {
    result *= i;
  }
  return result;
}

String grade(int score) {
  if (score < 0 || score > 100) {
    throw ArgumentError.value(score, 'score', 'Nilai harus 0-100');
  }
  if (score >= 85) return 'A';
  if (score >= 70) return 'B';
  if (score >= 60) return 'C';
  if (score >= 50) return 'D';
  return 'E';
}

double average(List<int> values) {
  if (values.isEmpty) {
    throw ArgumentError('List nilai tidak boleh kosong');
  }
  final total = values.reduce((a, b) => a + b);
  return total / values.length;
}

bool isEven(int value) => value % 2 == 0;

String safeDivide(int a, int b) {
  try {
    if (b == 0) {
      throw Exception('Pembagian dengan nol');
    }
    return 'Hasil: ${a / b}';
  } catch (_) {
    return 'Tidak bisa membagi dengan nol';
  }
}

Future<String> fetchWelcomeMessage() async {
  await Future<void>.delayed(const Duration(milliseconds: 10));
  return 'Selamat datang di Flutter!';
}
