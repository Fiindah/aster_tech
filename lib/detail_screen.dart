import 'package:aster_tech/cart_manager.dart';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../model/product.dart';

class ProductDetailScreen extends StatefulWidget {
  final Product product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int quantity = 1;
  late String selectedImage;

  @override
  void initState() {
    super.initState();
    selectedImage = widget.product.imageUrls.isNotEmpty
        ? widget.product.imageUrls.first
        : widget.product.imageUrl;
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bool isWide = constraints.maxWidth > 800;
        final double titleSize = isWide ? 28 : 22;
        final double descSize = isWide ? 18 : 14;
        final double priceSize = isWide ? 24 : 18;

        return Scaffold(
          appBar: AppBar(
            title: Text(widget.product.name),
            backgroundColor: Colors.teal,
            foregroundColor: Colors.white,
            actions: [
              IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: () {
                  Navigator.pop(context, true);
                },
              ),
            ],
          ),
          body: isWide
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.all(16),
                        child: _buildImagesSection(isWide),
                      ),
                    ),
                    Expanded(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.all(16),
                        child: Center(
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 600),
                            child: _buildProductInfo(
                              titleSize,
                              descSize,
                              priceSize,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                )
              : SingleChildScrollView(
                  child: Column(
                    children: [
                      _buildImagesSection(isWide),
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: _buildProductInfo(
                          titleSize,
                          descSize,
                          priceSize,
                        ),
                      ),
                    ],
                  ),
                ),
        );
      },
    );
  }

  Widget _buildImagesSection(bool isWide) {
    final imageWidget = AspectRatio(
      aspectRatio: 1,
      child: CachedNetworkImage(
        imageUrl: selectedImage,
        fit: BoxFit.cover,
        width: double.infinity,
        placeholder: (context, url) =>
            const Center(child: CircularProgressIndicator()),
        errorWidget: (context, url, error) => const Center(
          child: Icon(Icons.broken_image, size: 80, color: Colors.grey),
        ),
      ),
    );

    return Column(
      children: [
        ConstrainedBox(
          constraints: const BoxConstraints(maxHeight: 400),
          child: isWide
              ? ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: imageWidget,
                )
              : imageWidget,
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 90,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: widget.product.imageUrls.length,
            padding: const EdgeInsets.symmetric(horizontal: 6),
            itemBuilder: (context, index) {
              final url = widget.product.imageUrls[index];
              final bool isActive = url == selectedImage;

              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                child: InkWell(
                  onTap: () => setState(() => selectedImage = url),
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: isActive ? Colors.orange : Colors.transparent,
                        width: 3,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: CachedNetworkImage(
                        imageUrl: url,
                        width: 80,
                        height: 80,
                        fit: BoxFit.cover,
                        placeholder: (context, url) => const SizedBox(
                          width: 80,
                          height: 80,
                          child: Center(
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                        ),
                        errorWidget: (context, url, error) => const SizedBox(
                          width: 80,
                          height: 80,
                          child: Center(
                            child: Icon(Icons.broken_image, color: Colors.grey),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildProductInfo(
    double titleSize,
    double descSize,
    double priceSize,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.product.name,
          style: TextStyle(fontSize: titleSize, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Text(widget.product.description, style: TextStyle(fontSize: descSize)),
        const SizedBox(height: 16),
        Text(
          "Rp ${widget.product.price.toStringAsFixed(0)}",
          style: TextStyle(
            fontSize: priceSize,
            fontWeight: FontWeight.bold,
            color: Colors.teal,
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            IconButton(
              icon: const Icon(Icons.remove),
              onPressed: () {
                if (quantity > 1) setState(() => quantity--);
              },
            ),
            Text(quantity.toString(), style: const TextStyle(fontSize: 18)),
            IconButton(
              icon: const Icon(Icons.add),
              onPressed: () => setState(() => quantity++),
            ),
          ],
        ),
        const SizedBox(height: 24),

        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange,
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            onPressed: () {
              setState(() {
                CartManager.addToCart(widget.product);
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    "${widget.product.name} ditambahkan ke keranjang ($quantity)",
                  ),
                  duration: const Duration(seconds: 2),
                ),
              );
              Navigator.pop(context, true);
            },
            child: const Text(
              "Add to Cart",
              style: TextStyle(fontSize: 18, color: Colors.white),
            ),
          ),
        ),
        const SizedBox(height: 12),

        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.teal,
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    "Proses pembelian ${widget.product.name} ($quantity)",
                  ),
                ),
              );
            },
            child: const Text(
              "Buy Now",
              style: TextStyle(fontSize: 18, color: Colors.white),
            ),
          ),
        ),
      ],
    );
  }
}
