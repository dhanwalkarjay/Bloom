import '../../models/order_model.dart';
import '../mock/mock_orders.dart';

class OrderRepository {
  static final List<Order> _orders = List<Order>.from(mockOrders);

  Future<List<Order>> getOrderHistory(String userId) async {
    // TODO: replace with Supabase query
    return Future.value(
      _orders.where((order) => order.userId == userId).toList(),
    );
  }

  Future<Order> getOrderById(String id) async {
    // TODO: replace with Supabase query
    final matchingOrders = _orders.where((item) => item.id == id).toList();
    if (matchingOrders.isEmpty) {
      throw StateError('Order not found: $id');
    }
    return Future.value(matchingOrders.first);
  }

  Future<Order> placeOrder(Order order) async {
    // TODO: replace with Supabase submission
    _orders.add(order);
    return Future.value(order);
  }
}
