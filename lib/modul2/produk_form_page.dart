import 'package:flutter/material.dart';

import 'product_data.dart';
import 'produk_detail_page.dart';

class ProdukFormPage extends StatefulWidget {
  const ProdukFormPage({super.key});

  @override
  State<ProdukFormPage> createState() => _ProdukFormPageState();
}

class _ProdukFormPageState extends State<ProdukFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _hargaController = TextEditingController();
  final _deskripsiController = TextEditingController();

  @override
  void dispose() {
    _namaController.dispose();
    _hargaController.dispose();
    _deskripsiController.dispose();
    super.dispose();
  }

  void _simpan() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final product = Product(
      name: _namaController.text.trim(),
      price: int.parse(_hargaController.text.trim()),
      description: _deskripsiController.text.trim(),
    );

    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => ProdukDetailPage(product: product)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Form Produk')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              'Tambah Produk',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 4),
            const Text('Isi data produk, lalu tekan Simpan.'),
            const SizedBox(height: 20),
            TextFormField(
              key: const Key('namaProdukField'),
              controller: _namaController,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: 'Nama Produk',
                hintText: 'Contoh: Kopi Arabika',
                prefixIcon: Icon(Icons.inventory_2_outlined),
                border: OutlineInputBorder(),
              ),
              validator: validateProductName,
            ),
            const SizedBox(height: 16),
            TextFormField(
              key: const Key('hargaProdukField'),
              controller: _hargaController,
              keyboardType: TextInputType.number,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: 'Harga',
                hintText: 'Contoh: 25000',
                prefixText: 'Rp ',
                prefixIcon: Icon(Icons.payments_outlined),
                border: OutlineInputBorder(),
              ),
              validator: validateProductPrice,
            ),
            const SizedBox(height: 16),
            TextFormField(
              key: const Key('deskripsiProdukField'),
              controller: _deskripsiController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Deskripsi (opsional)',
                alignLabelWithHint: true,
                prefixIcon: Icon(Icons.notes_outlined),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: _simpan,
              icon: const Icon(Icons.save),
              label: const Text('Simpan'),
            ),
          ],
        ),
      ),
    );
  }
}
