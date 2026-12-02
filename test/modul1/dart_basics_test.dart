import 'package:flutter_test/flutter_test.dart';
import 'package:tokokita/modul1/dart_basics.dart';

void main() {
  group('greet', () {
    test('menyapa nama', () {
      expect(greet('Flutter'), 'Halo, Flutter!');
    });
  });

  group('factorial', () {
    test('menghitung faktorial 5', () {
      expect(factorial(5), 120);
    });

    test('faktorial 0 adalah 1', () {
      expect(factorial(0), 1);
    });

    test('melempar error untuk bilangan negatif', () {
      expect(() => factorial(-1), throwsArgumentError);
    });
  });

  group('grade', () {
    test('nilai 90 mendapat A', () {
      expect(grade(90), 'A');
    });

    test('nilai 70 mendapat B', () {
      expect(grade(70), 'B');
    });

    test('nilai di luar 0-100 ditolak', () {
      expect(() => grade(101), throwsArgumentError);
    });
  });

  group('average', () {
    test('menghitung rata-rata', () {
      expect(average([80, 90, 100]), 90.0);
    });

    test('list kosong ditolak', () {
      expect(() => average([]), throwsArgumentError);
    });
  });

  test('isEven membedakan genap dan ganjil', () {
    expect(isEven(4), isTrue);
    expect(isEven(7), isFalse);
  });

  test('Student.introduce menampilkan nama dan NIM', () {
    const student = Student(name: 'Johanes', nim: 'H1D024056');
    expect(student.introduce(), 'Halo, saya Johanes (H1D024056).');
  });

  test('safeDivide menangani pembagian nol', () {
    expect(safeDivide(10, 2), 'Hasil: 5.0');
    expect(safeDivide(10, 0), 'Tidak bisa membagi dengan nol');
  });

  test('fetchWelcomeMessage mengembalikan pesan async', () async {
    expect(await fetchWelcomeMessage(), 'Selamat datang di Flutter!');
  });
}
