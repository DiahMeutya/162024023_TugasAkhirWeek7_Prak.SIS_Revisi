// 162024023 - DIAH MEUTYA AFFIFAH
// TUGAS AKHIR WEEK 7 - 4.4 MAIN SCREEN (PROP DRILLING & HAPUS PRODUK)
import 'package:flutter/material.dart';

import '../models/cart_item.dart';
import '../models/drink.dart';
import '../repositories/product_repository.dart';
import 'add_product.dart';
import 'cart_page.dart';
import 'edit_product.dart';
import 'home_page.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => MainScreenState();
}

class MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;
  final List<CartItem> _cartItems = [];
  final ProductRepository _productRepository = ProductRepository();

  // ID produk lokal disesuaikan dengan ID API DummyJSON (1-4)
  final List<Drink> _drinkList = [
    const Drink(
      id: 1,
      title: 'Espresso',
      price: 18000,
      description:
          'Ekstraksi biji kopi pilihan dengan crema tebal dan aroma kuat.',
      thumbnail: 'assets/espresso.jpeg',
    ),
    const Drink(
      id: 2,
      title: 'Americano',
      price: 20000,
      description:
          'Perpaduan shot espresso klasik dengan air mineral dingin/panas.',
      thumbnail: 'assets/americano.jpeg',
    ),
    const Drink(
      id: 3,
      title: 'Matcha Latte',
      price: 25000,
      description:
          'Bubuk matcha Jepang autentik berpadu dengan susu creamy lembut.',
      thumbnail: 'assets/matcha.jpeg',
    ),
    const Drink(
      id: 4,
      title: 'Chocolate Frappe',
      price: 28000,
      description:
          'Minuman cokelat dingin yang diblend halus dengan rasa manis pas.',
      thumbnail: 'assets/chocolate_frappe.jpeg',
    ),
  ];

  void _addProduct(Drink newDrink) {
    setState(() {
      _drinkList.add(newDrink);
    });
  }

  void _updateProduct(Drink updatedDrink) {
    setState(() {
      final index = _drinkList.indexWhere(
        (drink) => drink.id == updatedDrink.id,
      );
      if (index != -1) {
        _drinkList[index] = updatedDrink;
      }
    });
  }

  Future<void> _deleteProduct(int id) async {
    final targetIndex = _drinkList.indexWhere((drink) => drink.id == id);
    if (targetIndex == -1) return;
    final targetDrink = _drinkList[targetIndex];

    final bool? confirmed = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        bool isDeleting = false;
        return StatefulBuilder(
          builder: (ctx, setDialogState) {
            return AlertDialog(
              title: const Text('Hapus Menu?'),
              content: Text(
                'Yakin ingin menghapus "${targetDrink.title}" dari daftar menu?',
              ),
              actions: [
                TextButton(
                  onPressed: isDeleting
                      ? null
                      : () => Navigator.pop(dialogContext, false),
                  child: const Text('Batal'),
                ),
                TextButton(
                  onPressed: isDeleting
                      ? null
                      : () async {
                          setDialogState(() => isDeleting = true);
                          try {
                            await _productRepository.deleteProduct(id);
                            if (!dialogContext.mounted) return;
                            Navigator.pop(dialogContext, true);
                          } catch (e) {
                            setDialogState(() => isDeleting = false);
                            if (!mounted) return;
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  e.toString().replaceFirst('Exception: ', ''),
                                ),
                                backgroundColor: Colors.red,
                                behavior: SnackBarBehavior.floating,
                              ),
                            );
                          }
                        },
                  child: isDeleting
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text(
                          'Hapus',
                          style: TextStyle(color: Colors.red),
                        ),
                ),
              ],
            );
          },
        );
      },
    );

    if (confirmed == true && mounted) {
      setState(() {
        _drinkList.removeWhere((drink) => drink.id == id);
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${targetDrink.title} berhasil dihapus.'),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  void navigateToAddPage(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AddProductPage(
          onSave: (Drink newDrink) {
            _addProduct(newDrink);
          },
        ),
      ),
    );
  }

  void navigateToEditPage(BuildContext context, Drink drinkToEdit) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => EditProductPage(
          existingDrink: drinkToEdit,
          onSave: (Drink updatedDrink) {
            _updateProduct(updatedDrink);
          },
        ),
      ),
    );
  }

  void _addToCart(Drink drink, int quantity) {
    setState(() {
      final existingIndex = _cartItems.indexWhere(
        (item) => item.drink.id == drink.id,
      );
      if (existingIndex != -1) {
        _cartItems[existingIndex].quantity += quantity;
      } else {
        _cartItems.add(CartItem(drink: drink, quantity: quantity));
      }
    });
  }

  void _removeFromCart(int drinkId) {
    setState(() {
      _cartItems.removeWhere((item) => item.drink.id == drinkId);
    });
  }

  void clearCart() {
    setState(() {
      _cartItems.clear();
    });
  }

  List<Widget> buildPages() {
    return [
      HomePage(
        drinkList: _drinkList,
        onAddToCart: _addToCart,
        onAdd: () => navigateToAddPage(context),
        onEdit: (Drink drink) => navigateToEditPage(context, drink),
        onDelete: _deleteProduct,
      ),
      CartPage(
        cartItems: _cartItems,
        onRemoveFromCart: _removeFromCart,
        onClearCart: clearCart,
      ),
    ];
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = buildPages();
    return Scaffold(
      body: pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        items: <BottomNavigationBarItem>[
          const BottomNavigationBarItem(
            icon: Icon(Icons.local_cafe),
            label: 'Menu',
          ),
          BottomNavigationBarItem(
            icon: Badge(
              label: Text(_cartItems.length.toString()),
              isLabelVisible: _cartItems.isNotEmpty,
              child: const Icon(Icons.shopping_cart),
            ),
            label: 'Keranjang',
          ),
        ],
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
      ),
    );
  }
}
