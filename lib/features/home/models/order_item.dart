enum OrderStatus {pending, completed, cancelled}

class OrderItem {

  const OrderItem({
    required this.id,
    required this.title,
    required this.status,
    required this.amount,
  });

  OrderItem copyWith({OrderStatus? status, String? title, int? amount}) {
    return OrderItem(
      id: id,
      title: title ?? this.title,
      status: status ?? this.status,
      amount: amount ?? this.amount,
    );
  }

  final int id;
  final String title;
  final OrderStatus status;
  final int amount;
}

final List<OrderItem> orders = [
  const OrderItem(id: 1, title: 'سفارش 1', status: OrderStatus.pending,amount: 250000),
  const OrderItem(id: 2, title: 'سفارش 2', status: OrderStatus.completed,amount: 250000),
  const OrderItem(id: 3, title: 'سفارش 3', status: OrderStatus.cancelled,amount: 250000),
  const OrderItem(id: 4, title: 'سفارش 4', status: OrderStatus.pending,amount: 250000),
  const OrderItem(id: 5, title: 'سفارش 5', status: OrderStatus.pending,amount: 250000),
  const OrderItem(id: 6, title: 'سفارش 6', status: OrderStatus.completed,amount: 250000),
  const OrderItem(id: 7, title: 'سفارش 7', status: OrderStatus.cancelled,amount: 250000),
  const OrderItem(id: 8, title: 'سفارش 8', status: OrderStatus.pending,amount: 250000),
];