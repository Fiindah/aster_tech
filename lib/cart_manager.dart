import '../model/product.dart';

class CartManager {
  static final List<Product> cart = [];

  static void addToCart(Product product) {
    cart.add(product);
  }

  static void removeFromCart(Product product) {
    cart.remove(product);
  }

  static void clearCart() {
    cart.clear();
  }
}
