import 'package:flutter/material.dart';

import 'column_widget_page.dart';
import 'hello_world_page.dart';
import 'produk_form_page.dart';
import 'produk_page.dart';
import 'row_widget_page.dart';

class Modul2HomePage extends StatelessWidget {
  const Modul2HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Modul 2 - Widget dan Desain')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.widgets,
                  size: 36,
                  color: colorScheme.onPrimaryContainer,
                ),
                const SizedBox(height: 12),
                Text(
                  'Belajar Widget Flutter',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: colorScheme.onPrimaryContainer,
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Contoh StatelessWidget, Column, Row, Form, dan ListView.',
                  style: TextStyle(color: colorScheme.onPrimaryContainer),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _MenuTile(
            icon: Icons.waving_hand,
            title: 'Hello World',
            subtitle: 'StatelessWidget pertama',
            onTap: () => _open(context, const HelloWorldPage()),
          ),
          _MenuTile(
            icon: Icons.view_column,
            title: 'Column',
            subtitle: 'Menyusun widget secara vertikal',
            onTap: () => _open(context, const ColumnWidgetPage()),
          ),
          _MenuTile(
            icon: Icons.view_week,
            title: 'Row',
            subtitle: 'Menyusun widget secara horizontal',
            onTap: () => _open(context, const RowWidgetPage()),
          ),
          _MenuTile(
            icon: Icons.edit_note,
            title: 'Form Produk',
            subtitle: 'Input produk dan lihat detailnya',
            onTap: () => _open(context, const ProdukFormPage()),
          ),
          _MenuTile(
            icon: Icons.list_alt,
            title: 'Daftar Produk',
            subtitle: 'ListView dengan tiga produk contoh',
            onTap: () => _open(context, const ProdukPage()),
          ),
        ],
      ),
    );
  }

  void _open(BuildContext context, Widget page) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }
}

class _MenuTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _MenuTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
