import 'package:flutter/material.dart';

class ColumnWidgetPage extends StatelessWidget {
  const ColumnWidgetPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Column Widget')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _ColumnItem(
              color: Colors.indigo,
              icon: Icons.looks_one,
              label: 'Item pertama',
            ),
            const SizedBox(height: 12),
            _ColumnItem(
              color: Colors.teal,
              icon: Icons.looks_two,
              label: 'Item kedua',
            ),
            const SizedBox(height: 12),
            _ColumnItem(
              color: Colors.orange,
              icon: Icons.looks_3,
              label: 'Item ketiga',
            ),
          ],
        ),
      ),
    );
  }
}

class _ColumnItem extends StatelessWidget {
  final Color color;
  final IconData icon;
  final String label;

  const _ColumnItem({
    required this.color,
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          Icon(icon, color: color),
          const SizedBox(width: 12),
          Text(
            label,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: color,
                  fontWeight: FontWeight.bold,
                ),
          ),
        ],
      ),
    );
  }
}
