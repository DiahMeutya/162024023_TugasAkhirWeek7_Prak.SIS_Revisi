// 162024023 - DIAH MEUTYA AFFIFAH
// TUGAS AKHIR WEEK 7 - 4.5 HALAMAN KATALOG MENU
import 'package:flutter/material.dart';

import '../models/drink.dart';
import 'drink_detail_page.dart';

const blue = Color(0xFF477FA8);
const darkBlue = Color(0xFF304D63);
const cream = Color(0xFFFFF8ED);
const paleBlue = Color(0xFFDCEAF4);

class HomePage extends StatefulWidget {
  final List<Drink> drinkList;
  final Function(Drink, int) onAddToCart;
  final void Function() onAdd;
  final void Function(Drink) onEdit;
  final void Function(int) onDelete;

  const HomePage({
    super.key,
    required this.drinkList,
    required this.onAddToCart,
    required this.onAdd,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  HomePageState createState() => HomePageState();
}

class HomePageState extends State<HomePage> {
  String searchText = '';

  void _openDetail(Drink drink) {
    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            DrinkDetailPage(drink: drink, onAddToCart: widget.onAddToCart),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
        transitionDuration: const Duration(milliseconds: 300),
      ),
    );
  }

  Widget _buildCardImage(String path) {
    if (path.startsWith('http://') || path.startsWith('https://')) {
      return Image.network(
        path,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) {
          return const Center(
            child: Icon(Icons.local_cafe, size: 45, color: blue),
          );
        },
      );
    }
    return Image.asset(
      path,
      fit: BoxFit.contain,
      errorBuilder: (context, error, stackTrace) {
        return const Center(
          child: Icon(Icons.local_cafe, size: 45, color: blue),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final drinks = widget.drinkList
        .where(
          (drink) =>
              drink.name.toLowerCase().contains(searchText.toLowerCase()),
        )
        .toList();

    return Scaffold(
      backgroundColor: cream,
      appBar: AppBar(
        backgroundColor: cream,
        foregroundColor: darkBlue,
        centerTitle: false,
        title: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.coffee, color: blue, size: 25),
            SizedBox(width: 8),
            Text('Cafe Diah', style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
              decoration: BoxDecoration(
                color: paleBlue,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Made for Your Mood 💙',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: darkBlue,
                    ),
                  ),
                  SizedBox(height: 3),
                  Text(
                    'Pilih minuman sesuai suasana hatimu ya sobat...',
                    style: TextStyle(color: darkBlue, fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TextField(
              onChanged: (value) {
                setState(() {
                  searchText = value;
                });
              },
              decoration: InputDecoration(
                hintText: 'Cari minuman favorit...',
                prefixIcon: const Icon(Icons.search, color: blue),
                filled: true,
                fillColor: Colors.white,
                isDense: true,
                contentPadding: const EdgeInsets.symmetric(vertical: 10),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(13),
                  borderSide: const BorderSide(color: paleBlue),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(13),
                  borderSide: const BorderSide(color: paleBlue),
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Menu Pilihan untukmu',
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                          color: darkBlue,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'Manisnya hari dimulai di sini, Sobat Ngopi ☕💙',
                        style: TextStyle(fontSize: 12, color: darkBlue),
                      ),
                    ],
                  ),
                ),
                FilledButton.icon(
                  onPressed: widget.onAdd,
                  icon: const Icon(Icons.add, size: 18),
                  label: const Text('Tambah Menu'),
                  style: FilledButton.styleFrom(
                    backgroundColor: blue,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: drinks.isEmpty
                ? const Center(child: Text('Minuman tidak ditemukan.'))
                : LayoutBuilder(
                    builder: (context, constraints) {
                      final columns = constraints.maxWidth >= 850
                          ? 3
                          : constraints.maxWidth >= 480
                          ? 2
                          : 1;

                      return Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 1000),
                          child: GridView.builder(
                            padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                            itemCount: drinks.length,
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: columns,
                                  crossAxisSpacing: 14,
                                  mainAxisSpacing: 14,
                                  mainAxisExtent: 300,
                                ),
                            itemBuilder: (context, index) {
                              final drink = drinks[index];

                              return TweenAnimationBuilder<double>(
                                tween: Tween(begin: 0.95, end: 1),
                                duration: Duration(
                                  milliseconds: 250 + index * 50,
                                ),
                                curve: Curves.easeOut,
                                builder: (context, value, child) {
                                  return Transform.scale(
                                    scale: value,
                                    child: child,
                                  );
                                },
                                child: Card(
                                  color: Colors.white,
                                  elevation: 2,
                                  shadowColor: blue.withValues(alpha: 0.12),
                                  margin: EdgeInsets.zero,
                                  clipBehavior: Clip.antiAlias,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(17),
                                    side: const BorderSide(color: paleBlue),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(10),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        InkWell(
                                          onTap: () => _openDetail(drink),
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                          child: Container(
                                            height: 120,
                                            width: double.infinity,
                                            padding: const EdgeInsets.all(5),
                                            decoration: BoxDecoration(
                                              color: cream,
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                            ),
                                            child: ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              child: _buildCardImage(
                                                drink.imageUrl,
                                              ),
                                            ),
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        Text(
                                          drink.name,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.bold,
                                            color: darkBlue,
                                          ),
                                        ),
                                        const SizedBox(height: 3),
                                        Text(
                                          'Rp ${drink.price}',
                                          style: const TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.w600,
                                            color: blue,
                                          ),
                                        ),
                                        const SizedBox(height: 7),
                                        SizedBox(
                                          width: double.infinity,
                                          height: 35,
                                          child: FilledButton.icon(
                                            onPressed: () {
                                              widget.onAddToCart(drink, 1);
                                              ScaffoldMessenger.of(
                                                context,
                                              ).showSnackBar(
                                                SnackBar(
                                                  content: Text(
                                                    '${drink.name} ditambahkan ke keranjang.',
                                                  ),
                                                  behavior:
                                                      SnackBarBehavior.floating,
                                                  duration: const Duration(
                                                    seconds: 2,
                                                  ),
                                                ),
                                              );
                                            },
                                            icon: const Icon(
                                              Icons.shopping_bag_outlined,
                                              size: 16,
                                            ),
                                            label: const Text(
                                              'Tambah ke Keranjang',
                                              style: TextStyle(fontSize: 12),
                                            ),
                                            style: FilledButton.styleFrom(
                                              backgroundColor: blue,
                                              foregroundColor: Colors.white,
                                              padding: EdgeInsets.zero,
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(9),
                                              ),
                                            ),
                                          ),
                                        ),
                                        const Spacer(),
                                        Row(
                                          children: [
                                            Expanded(
                                              child: TextButton(
                                                onPressed: () =>
                                                    _openDetail(drink),
                                                style: TextButton.styleFrom(
                                                  foregroundColor: blue,
                                                  padding: EdgeInsets.zero,
                                                ),
                                                child: const Text(
                                                  'Lihat Detail',
                                                  style: TextStyle(
                                                    fontSize: 11,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            IconButton(
                                              tooltip: 'Edit menu',
                                              onPressed: () =>
                                                  widget.onEdit(drink),
                                              icon: const Icon(
                                                Icons.edit_outlined,
                                                size: 18,
                                              ),
                                              color: blue,
                                              visualDensity:
                                                  VisualDensity.compact,
                                            ),
                                            IconButton(
                                              tooltip: 'Hapus menu',
                                              onPressed: () =>
                                                  widget.onDelete(drink.id),
                                              icon: const Icon(
                                                Icons.delete_outline,
                                                size: 18,
                                              ),
                                              color: Colors.redAccent,
                                              visualDensity:
                                                  VisualDensity.compact,
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
