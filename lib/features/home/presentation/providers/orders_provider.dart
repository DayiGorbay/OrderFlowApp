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
}

final ordersProvider = NotifierProvider<OrderNotifier, List<OrderItem>>(
  () => OrderNotifier(),
);