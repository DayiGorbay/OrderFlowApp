import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:orderflow_app/features/home/models/order_item.dart';

class OrderNotifier extends Notifier<List<OrderItem>> {
  @override
  List<OrderItem> build() {
    return orders;
  }

  void deleteOrder(int id) {
    state = state.where((o) => o.id != id).toList();
  }

  void markCompleted(int id) {
    state = state.map(
      (o) => o.id == id ? o.copyWith(
        status:OrderStatus.completed) : o
    ).toList();
  }

  void orderCreate ({required String title, required int amount}) {
    int nextId = 1;
    for (final order in state) {
      if (order.id >= nextId) {
        nextId = order.id + 1;
      }
    }

    final newOrder = OrderItem(id: nextId, title: title, status: OrderStatus.pending, amount: amount);

    state = [...state, newOrder];
  }
}

final ordersProvider = NotifierProvider<OrderNotifier, List<OrderItem>>(
  () => OrderNotifier(),
);