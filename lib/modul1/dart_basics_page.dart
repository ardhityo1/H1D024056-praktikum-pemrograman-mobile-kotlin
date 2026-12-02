import 'package:flutter/material.dart';

import 'dart_basics.dart';

class DartBasicsPage extends StatefulWidget {
  const DartBasicsPage({super.key});

  @override
  State<DartBasicsPage> createState() => _DartBasicsPageState();
}

class _DartBasicsPageState extends State<DartBasicsPage> {
  String _welcomeMessage = 'Memuat pesan...';

  @override
  void initState() {
    super.initState();
    _loadWelcomeMessage();
  }

  Future<void> _loadWelcomeMessage() async {
    final message = await fetchWelcomeMessage();
    if (!mounted) return;
    setState(() => _welcomeMessage = message);
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Modul 1 - Dasar Dart'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [colorScheme.primary, colorScheme.tertiary],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.code, color: Colors.white, size: 36),
                const SizedBox(height: 12),
                Text(
                  greet('Flutter'),
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Contoh dasar bahasa Dart sebelum masuk ke Flutter.',
                  style: TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _SectionCard(
            icon: Icons.data_object,
            title: 'Tipe Data',
            lines: const [
              'int: 24',
              'double: 3.14',
              'String: "Pemrograman Mobile"',
              'bool: true',
              'var: otomatis mengikuti nilai',
            ],
          ),
          _SectionCard(
            icon: Icons.calculate,
            title: 'Operasi Matematika & Logika',
            lines: [
              '10 + 5 = ${10 + 5}',
              '10 / 4 = ${10 / 4}',
              '10 > 5 = ${10 > 5}',
              'true && false = ${true && false}',
              'isEven(8) = ${isEven(8)}',
            ],
          ),
          _SectionCard(
            icon: Icons.alt_route,
            title: 'Struktur Kontrol',
            lines: [
              'Nilai 90 -> grade ${grade(90)}',
              'Nilai 70 -> grade ${grade(70)}',
              'Nilai 55 -> grade ${grade(55)}',
            ],
          ),
          _SectionCard(
            icon: Icons.functions,
            title: 'Fungsi',
            lines: [
              'factorial(5) = ${factorial(5)}',
              'average([80, 90, 100]) = ${average([80, 90, 100])}',
              'safeDivide(10, 2) = ${safeDivide(10, 2)}',
            ],
          ),
          _SectionCard(
            icon: Icons.school,
            title: 'Kelas & Objek',
            lines: [
              const Student(name: 'Johanes', nim: 'H1D024056').introduce(),
            ],
          ),
          _SectionCard(
            icon: Icons.warning_amber,
            title: 'Eksepsi',
            lines: [
              'safeDivide(10, 0) = ${safeDivide(10, 0)}',
            ],
          ),
          _SectionCard(
            icon: Icons.sync,
            title: 'Async & Await',
            lines: [_welcomeMessage],
          ),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final List<String> lines;

  const _SectionCard({
    required this.icon,
    required this.title,
    required this.lines,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 20),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ...lines.map(
              (line) => Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Text(line),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
