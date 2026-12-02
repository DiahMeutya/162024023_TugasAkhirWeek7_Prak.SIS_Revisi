// 162024023 - DIAH MEUTYA AFFIFAH
// TUGAS AKHIR WEEK 7 - 4.3 HALAMAN EDIT PRODUK
import 'package:flutter/material.dart';

import '../models/drink.dart';
import '../repositories/product_repository.dart';

class EditProductPage extends StatefulWidget {
  final Function(Drink) onSave;
  final Drink existingDrink;

  const EditProductPage({
    super.key,
    required this.onSave,
    required this.existingDrink,
  });

  @override
  EditProductPageState createState() => EditProductPageState();
}

class EditProductPageState extends State<EditProductPage> {
  final _formKey = GlobalKey<FormState>();
  final ProductRepository _repository = ProductRepository();

  final _nameController = TextEditingController();
  final _priceController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _imageUrlController = TextEditingController();

  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    _nameController.text = widget.existingDrink.title;
    _priceController.text = widget.existingDrink.price.toString();
    _descriptionController.text = widget.existingDrink.description ?? '';
    _imageUrlController.text = widget.existingDrink.imageUrl;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _priceController.dispose();
    _descriptionController.dispose();
    _imageUrlController.dispose();
    super.dispose();
  }

  Future<void> _submitForm() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isSubmitting = true);

      final title = _nameController.text.trim();
      final price = num.parse(_priceController.text.trim());
      final description = _descriptionController.text.trim();
      final thumbnail = _imageUrlController.text.trim();

      try {
        await _repository.updateProduct(
          id: widget.existingDrink.id,
          title: title,
          price: price,
          description: description,
          thumbnail: thumbnail,
        );

        if (!mounted) return;

        final updatedDrink = widget.existingDrink.copyWith(
          title: title,
          price: price,
          description: description,
          thumbnail: thumbnail,
        );

        widget.onSave(updatedDrink);

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Produk "$title" berhasil diperbarui!'),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
          ),
        );

        Navigator.of(context).pop();
      } catch (e) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(e.toString().replaceFirst('Exception: ', '')),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
          ),
        );
      } finally {
        if (mounted) {
          setState(() => _isSubmitting = false);
        }
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Validasi Gagal! Silakan perbaiki error di form.'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Produk')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: _nameController,
                  enabled: !_isSubmitting,
                  decoration: const InputDecoration(
                    labelText: 'Nama Produk',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.fastfood),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Nama produk tidak boleh kosong.';
                    }
                    if (value.trim().length < 3) {
                      return 'Nama produk minimal 3 karakter.';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16.0),
                TextFormField(
                  controller: _priceController,
                  enabled: !_isSubmitting,
                  decoration: const InputDecoration(
                    labelText: 'Harga',
                    prefixText: 'Rp ',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.price_change),
                  ),
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Harga tidak boleh kosong.';
                    }
                    final price = num.tryParse(value.trim());
                    if (price == null) {
                      return 'Masukkan harga dalam bentuk angka.';
                    }
                    if (price <= 0) {
                      return 'Harga harus lebih dari 0.';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16.0),
                TextFormField(
                  controller: _descriptionController,
                  enabled: !_isSubmitting,
                  maxLines: 2,
                  decoration: const InputDecoration(
                    labelText: 'Deskripsi Minuman',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.description_outlined),
                  ),
                ),
                const SizedBox(height: 16.0),
                TextFormField(
                  controller: _imageUrlController,
                  enabled: !_isSubmitting,
                  decoration: const InputDecoration(
                    labelText: 'Path Aset / URL Gambar',
                    hintText: 'Contoh: assets/espresso.jpeg atau https://...',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.image),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Path/URL gambar tidak boleh kosong.';
                    }
                    final isAsset =
                        value.startsWith('assets/') &&
                        (value.endsWith('.png') ||
                            value.endsWith('.jpg') ||
                            value.endsWith('.jpeg'));
                    final isUrl =
                        value.startsWith('http://') ||
                        value.startsWith('https://');
                    if (!isAsset && !isUrl) {
                      return "Isi dengan 'assets/...(.png/.jpg/.jpeg)' atau URL 'https://...'.";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 24.0),
                ElevatedButton(
                  onPressed: _isSubmitting ? null : _submitForm,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16.0),
                    textStyle: const TextStyle(fontSize: 18),
                  ),
                  child: _isSubmitting
                      ? const SizedBox(
                          height: 22,
                          width: 22,
                          child: CircularProgressIndicator(strokeWidth: 2.5),
                        )
                      : const Text('Update'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
