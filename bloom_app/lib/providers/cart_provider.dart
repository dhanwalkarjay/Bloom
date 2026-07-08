import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/order_model.dart';

final cartProvider = StateNotifierProvider<CartNotifier, List<OrderItem>>(
  (ref) => CartNotifier(),
);

class CartNotifier extends StateNotifier<List<OrderItem>> {
  CartNotifier() : super(const []);

  int get cartTotal {
    // Placeholder total until cart pricing is connected to product data.
    return state.fold<int>(0, (total, item) => total + item.quantity);
  }

  void addItem(OrderItem item) {
    // Simple local cart update for now; backend persistence comes later.
    final existingIndex = state.indexWhere(
      (cartItem) => cartItem.productId == item.productId,
    );
    if (existingIndex == -1) {
      state = [...state, item];
      return;
    }

    final updatedItems = [...state];
    final existingItem = updatedItems[existingIndex];
    updatedItems[existingIndex] = existingItem.copyWith(
      quantity: existingItem.quantity + item.quantity,
    );
    state = updatedItems;
  }

  void removeItem(String productId) {
    // Remove the matching cart item locally.
    state = state.where((item) => item.productId != productId).toList();
  }

  void updateQuantity(String productId, int quantity) {
    // Keep quantity changes local until the cart is backed by an API.
    if (quantity <= 0) {
      removeItem(productId);
      return;
    }

    state = state
        .map(
          (item) => item.productId == productId
              ? item.copyWith(quantity: quantity)
              : item,
        )
        .toList();
  }

  void clearCart() {
    // Clear the in-memory cart state.
    state = const [];
  }
}
