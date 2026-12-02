import 'package:flutter/material.dart';

import 'package:tokokita/bloc/produk_bloc.dart';
import 'package:tokokita/helpers/app_exception.dart';
import 'package:tokokita/model/produk.dart';
import 'package:tokokita/ui/produk_form.dart';
import 'package:tokokita/widget/warning_dialog.dart';

class ProdukDetail extends StatefulWidget {
  final Produk produk;

  const ProdukDetail({super.key, required this.produk});

  @override
  State<ProdukDetail> createState() => _ProdukDetailState();
}

class _ProdukDetailState extends State<ProdukDetail> {
  bool _isLoading = false;

  Future<void> _ubah() async {
    final berubah = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => ProdukForm(produk: widget.produk)),
    );
    if (berubah == true && mounted) {
      Navigator.pop(context, true);
    }
  }

  Future<void> _hapus() async {
    final setuju = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Hapus Produk'),
        content: Text(
          'Yakin ingin menghapus ${widget.produk.namaProduk}?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );

    if (setuju != true) return;

    setState(() => _isLoading = true);
    try {
      await ProdukBloc.deleteProduk(id: widget.produk.id);
      if (!mounted) return;
      Navigator.pop(context, true);
    } catch (error) {
      if (!mounted) return;
      await showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (_) => WarningDialog(description: pesanError(error)),
      );
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final produk = widget.produk;

    return Scaffold(
      appBar: AppBar(title: const Text('Detail Produk')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Container(
              padding: const EdgeInsets.all(24),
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
                  const Icon(
                    Icons.inventory_2,
                    color: Colors.white,
                    size: 40,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    produk.namaProduk ?? '-',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    produk.formattedPrice,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: Colors.white,
                        ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Card(
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.qr_code_2),
                    title: const Text('Kode Produk'),
                    trailing: Text(produk.kodeProduk ?? '-'),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.tag),
                    title: const Text('ID Produk'),
                    trailing: Text('${produk.id ?? '-'}'),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.payments_outlined),
                    title: const Text('Harga'),
                    trailing: Text(produk.formattedPrice),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              key: const Key('ubahProdukButton'),
              onPressed: _isLoading ? null : _ubah,
              icon: const Icon(Icons.edit),
              label: const Text('Ubah Produk'),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              key: const Key('hapusProdukButton'),
              onPressed: _isLoading ? null : _hapus,
              style: OutlinedButton.styleFrom(
                foregroundColor: colorScheme.error,
              ),
              icon: const Icon(Icons.delete_outline),
              label: const Text('Hapus Produk'),
            ),
          ],
        ),
      ),
    );
  }
}
