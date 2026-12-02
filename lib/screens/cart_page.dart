// 162024023 - DIAH MEUTYA AFFIFAH
// TUGAS AKHIR WEEK 7 - 4.6 HALAMAN KERANJANG BELANJA
import 'package:flutter/material.dart';

import '../models/cart_item.dart';

class CartPage extends StatefulWidget {
  final List<CartItem> cartItems;
  final Function(int) onRemoveFromCart;
  final VoidCallback onClearCart;

  const CartPage({
    super.key,
    required this.cartItems,
    required this.onRemoveFromCart,
    required this.onClearCart,
  });

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  final TextEditingController namaController = TextEditingController();
  final TextEditingController mejaController = TextEditingController();

  String? errorNama;
  String? errorMeja;

  @override
  void dispose() {
    namaController.dispose();
    mejaController.dispose();
    super.dispose();
  }

  bool validasiForm() {
    setState(() {
      errorNama = null;
      errorMeja = null;

      if (namaController.text.trim().isEmpty) {
        errorNama = 'Nama Pemesan tidak boleh kosong';
      }

      String nomor = mejaController.text.trim();
      int? angkaMeja = int.tryParse(nomor);

      if (nomor.isEmpty || angkaMeja == null) {
        errorMeja = 'Nomor Meja harus berupa angka';
      } else if (angkaMeja < 1 || angkaMeja > 20) {
        errorMeja = 'Nomor Meja harus antara 1-20';
      }
    });

    return errorNama == null && errorMeja == null;
  }

  void checkout(num total) {
    if (!validasiForm()) {
      return;
    }

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Checkout Berhasil'),
          content: Text(
            'Pesanan berhasil dibuat.\n'
            'Nama Pemesan: ${namaController.text.trim()}\n'
            'Nomor Meja: ${mejaController.text.trim()}\n'
            'Total pembayaran: Rp $total',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                widget.onClearCart();
                namaController.clear();
                mejaController.clear();
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    num total = 0;

    for (CartItem item in widget.cartItems) {
      total += item.drink.price * item.quantity;
    }

    return Scaffold(
      backgroundColor: const Color(0xFFFFF7FF),
      appBar: AppBar(
        title: const Text('Keranjang Cafe Diah'),
        centerTitle: true,
        backgroundColor: const Color(0xFFF8F5FA),
        actions: [
          if (widget.cartItems.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete_sweep),
              tooltip: 'Kosongkan Keranjang',
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: const Text('Konfirmasi'),
                    content: const Text('Yakin ingin mengosongkan keranjang?'),
                    actions: [
                      TextButton(
                        child: const Text('Batal'),
                        onPressed: () => Navigator.of(ctx).pop(),
                      ),
                      TextButton(
                        child: const Text('Kosongkan'),
                        onPressed: () {
                          widget.onClearCart();
                          Navigator.of(ctx).pop();
                        },
                      ),
                    ],
                  ),
                );
              },
            ),
        ],
      ),
      body: widget.cartItems.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.shopping_cart_outlined,
                    size: 80,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 12),
                  Text('Keranjang Anda kosong'),
                  SizedBox(height: 5),
                  Text('Silakan pilih minuman terlebih dahulu.'),
                ],
              ),
            )
          : SingleChildScrollView(
              child: Column(
                children: [
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: const EdgeInsets.all(12),
                    itemCount: widget.cartItems.length,
                    itemBuilder: (context, index) {
                      CartItem item = widget.cartItems[index];
                      num subtotal = item.drink.price * item.quantity;

                      return Card(
                        color: const Color(0xFFE8EAF6),
                        margin: const EdgeInsets.only(bottom: 12),
                        child: ListTile(
                          leading: item.drink.imageUrl.startsWith('http')
                              ? Image.network(
                                  item.drink.imageUrl,
                                  width: 55,
                                  height: 55,
                                  fit: BoxFit.cover,
                                  errorBuilder: (ctx, err, stack) =>
                                      const Icon(Icons.broken_image, size: 55),
                                )
                              : Image.asset(
                                  item.drink.imageUrl,
                                  width: 55,
                                  height: 55,
                                  fit: BoxFit.cover,
                                  errorBuilder: (ctx, err, stack) =>
                                      const Icon(Icons.broken_image, size: 55),
                                ),
                          title: Text(
                            item.drink.name,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          subtitle: Text(
                            '${item.quantity} x Rp ${item.drink.price}\n'
                            'Subtotal: Rp $subtotal',
                          ),
                          isThreeLine: true,
                          trailing: IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () {
                              widget.onRemoveFromCart(item.drink.id);
                            },
                          ),
                        ),
                      );
                    },
                  ),
                  Container(
                    padding: const EdgeInsets.all(20),
                    color: const Color(0xFFF8F5FA),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Total Pembayaran',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            Text(
                              'Rp $total',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: Colors.green,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        TextField(
                          controller: namaController,
                          decoration: InputDecoration(
                            labelText: 'Nama Pemesan',
                            hintText: 'Masukkan nama pemesan',
                            border: const OutlineInputBorder(),
                            errorText: errorNama,
                          ),
                        ),
                        const SizedBox(height: 12),
                        TextField(
                          controller: mejaController,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            labelText: 'Nomor Meja',
                            hintText: 'Masukkan nomor meja 1-20',
                            border: const OutlineInputBorder(),
                            errorText: errorMeja,
                          ),
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () => checkout(total),
                            child: const Text('Checkout'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
