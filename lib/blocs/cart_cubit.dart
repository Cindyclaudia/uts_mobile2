// lib/blocs/cart_cubit.dart
import 'package:bloc/bloc.dart';
import '../models/product_model.dart';

class CartItem {
  final ProductModel product;
  int qty;
  CartItem({required this.product, required this.qty});
}

class CartCubit extends Cubit<List<CartItem>> {
  CartCubit() : super([]);

  void addToCart(ProductModel product) {
    final cart = List<CartItem>.from(state);
    final idx = cart.indexWhere((c) => c.product.id == product.id);
    if (idx == -1) {
      cart.add(CartItem(product: product, qty: 1));
    } else {
      cart[idx].qty += 1;
    }
    emit(cart);
  }

  void removeFromCart(ProductModel product) {
    final cart = List<CartItem>.from(state);
    cart.removeWhere((c) => c.product.id == product.id);
    emit(cart);
  }

  void updateQuantity(ProductModel product, int qty) {
    final cart = List<CartItem>.from(state);
    final idx = cart.indexWhere((c) => c.product.id == product.id);
    if (idx != -1) {
      if (qty <= 0) {
        cart.removeAt(idx);
      } else {
        cart[idx].qty = qty;
      }
      emit(cart);
    }
  }

  int getTotalItems() => state.fold(0, (sum, c) => sum + c.qty);

  int getTotalPrice() => state.fold(0, (sum, c) => sum + c.qty * c.product.price);

  void clearCart() => emit([]);
}
