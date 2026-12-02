import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Center(
            child: CircleAvatar(
              radius: 48,
              child: Icon(Icons.person, size: 48),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Johanes Ardhityo Priharsanto',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          Text(
            'H1D024056',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 24),
          const Card(
            child: Column(
              children: [
                ListTile(
                  leading: Icon(Icons.badge_outlined),
                  title: Text('NIM'),
                  trailing: Text('H1D024056'),
                ),
                Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.schedule),
                  title: Text('Shift KRS'),
                  trailing: Text('Shift D'),
                ),
                Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.schedule_outlined),
                  title: Text('Shift Sekarang'),
                  trailing: Text('Shift H'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Tentang TokoKita',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Aplikasi praktikum Pemrograman Mobile yang dibangun '
                    'bertahap dari dasar Dart, widget Flutter, routes dan '
                    'local storage, REST API, hingga CRUD produk.',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
