import 'package:aster_tech/cart_manager.dart';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../model/product.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  Widget build(BuildContext context) {
    final cartItems = CartManager.cart;
    double totalHarga = cartItems.fold(0, (sum, item) => sum + item.price);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Keranjang"),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          bool isWide = constraints.maxWidth > 900;

          if (cartItems.isEmpty) {
            return const Center(
              child: Text(
                "Keranjang masih kosong",
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            );
          }

          if (isWide) {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 3,
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: cartItems.length,
                    itemBuilder: (context, index) {
                      final Product product = cartItems[index];
                      return _buildCartCard(product, isWide);
                    },
                  ),
                ),

                Expanded(
                  flex: 2,
                  child: Container(
                    padding: const EdgeInsets.all(24),
                    margin: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.teal.shade50,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const Text(
                          "Detail Belanja",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          "Total: Rp ${totalHarga.toStringAsFixed(0)}",
                          style: const TextStyle(
                            fontSize: 20,
                            color: Colors.teal,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Spacer(),
                        ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Checkout belum tersedia"),
                              ),
                            );
                          },
                          icon: const Icon(Icons.payment, color: Colors.white),
                          label: const Text(
                            "Lanjut ke Pembayaran",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: cartItems.length,
            itemBuilder: (context, index) {
              final Product product = cartItems[index];
              return _buildCartCard(product, isWide);
            },
          );
        },
      ),
    );
  }

  Widget _buildCartCard(Product product, bool isWide) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: CachedNetworkImage(
            imageUrl: product.imageUrls.isNotEmpty
                ? product.imageUrls.first
                : "",
            width: isWide ? 80 : 60,
            height: isWide ? 80 : 60,
            fit: BoxFit.cover,
            placeholder: (context, url) => const SizedBox(
              width: 28,
              height: 28,
              child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
            ),
            errorWidget: (context, url, error) =>
                const Icon(Icons.broken_image, color: Colors.grey, size: 40),
          ),
        ),
        title: Text(
          product.name,
          style: TextStyle(
            fontSize: isWide ? 18 : 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Text(
          "Rp ${product.price.toStringAsFixed(0)}",
          style: TextStyle(
            fontSize: isWide ? 16 : 14,
            color: Colors.teal,
            fontWeight: FontWeight.bold,
          ),
        ),
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.red),
          onPressed: () {
            setState(() {
              CartManager.removeFromCart(product);
            });
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Dihapus dari keranjang")),
            );
          },
        ),
      ),
    );
  }
}
