import 'package:flutter/material.dart';

import 'package:tokokita/bloc/produk_bloc.dart';
import 'package:tokokita/helpers/app_exception.dart';
import 'package:tokokita/helpers/validators.dart';
import 'package:tokokita/model/produk.dart';
import 'package:tokokita/widget/success_dialog.dart';
import 'package:tokokita/widget/warning_dialog.dart';

class ProdukForm extends StatefulWidget {
  final Produk? produk;

  const ProdukForm({super.key, this.produk});

  @override
  State<ProdukForm> createState() => _ProdukFormState();
}

class _ProdukFormState extends State<ProdukForm> {
  final _formKey = GlobalKey<FormState>();
  final _kodeController = TextEditingController();
  final _namaController = TextEditingController();
  final _hargaController = TextEditingController();
  bool _isLoading = false;

  bool get _isUpdate => widget.produk != null;

  @override
  void initState() {
    super.initState();
    final produk = widget.produk;
    if (produk != null) {
      _kodeController.text = produk.kodeProduk ?? '';
      _namaController.text = produk.namaProduk ?? '';
      _hargaController.text = produk.hargaProduk?.toString() ?? '';
    }
  }

  @override
  void dispose() {
    _kodeController.dispose();
    _namaController.dispose();
    _hargaController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() => _isLoading = true);
    final produk = Produk(
      id: widget.produk?.id,
      kodeProduk: _kodeController.text.trim(),
      namaProduk: _namaController.text.trim(),
      hargaProduk: int.parse(_hargaController.text.trim()),
    );

    try {
      if (_isUpdate) {
        await ProdukBloc.updateProduk(produk: produk);
      } else {
        await ProdukBloc.addProduk(produk: produk);
      }
      if (!mounted) return;
      await showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (_) => SuccessDialog(
          description: _isUpdate
              ? 'Produk berhasil diubah'
              : 'Produk berhasil disimpan',
          okClick: () => Navigator.pop(context, true),
        ),
      );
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
    return Scaffold(
      appBar: AppBar(
        title: Text(_isUpdate ? 'Ubah Produk' : 'Tambah Produk'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  _isUpdate ? 'UBAH PRODUK' : 'TAMBAH PRODUK',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 4),
                const Text('Lengkapi data produk di bawah ini.'),
                const SizedBox(height: 20),
                TextFormField(
                  key: const Key('kodeProdukField'),
                  controller: _kodeController,
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(
                    labelText: 'Kode Produk',
                    hintText: 'Contoh: KOPI-001',
                    prefixIcon: Icon(Icons.qr_code_2),
                    border: OutlineInputBorder(),
                  ),
                  validator: validateKodeProduk,
                ),
                const SizedBox(height: 16),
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
                  validator: validateNamaProduk,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  key: const Key('hargaProdukField'),
                  controller: _hargaController,
                  keyboardType: TextInputType.number,
                  onFieldSubmitted: (_) => _submit(),
                  decoration: const InputDecoration(
                    labelText: 'Harga',
                    hintText: 'Contoh: 45000',
                    prefixText: 'Rp ',
                    prefixIcon: Icon(Icons.payments_outlined),
                    border: OutlineInputBorder(),
                  ),
                  validator: validateHargaProduk,
                ),
                const SizedBox(height: 24),
                FilledButton.icon(
                  key: const Key('simpanProdukButton'),
                  onPressed: _isLoading ? null : _submit,
                  icon: _isLoading
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.save),
                  label: Text(_isUpdate ? 'UBAH' : 'SIMPAN'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
