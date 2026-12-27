import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:orderflow_app/features/home/models/order_item.dart';

class OrderDetailPage extends StatefulWidget{
  const OrderDetailPage ({
    super.key,
    required this.orderId,
    required this.order,
  });

  final String orderId;
  final OrderItem order;

  @override
  State<OrderDetailPage> createState () => _OrderDetailPageState();
}

class _OrderDetailPageState extends State<OrderDetailPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('جزئیات سفارش'),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.all(16),
        child: Column(
          children: [
            Card(
              margin: EdgeInsets.all(6),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text(widget.order.title),
                    const Divider(),
                            
                    _detailRow('عنوان سفارش', widget.order.title),
                    const Divider(),
                            
                    _detailRow('شماره سفارش', widget.order.id.toString()),
                    const Divider(),
                            
                    _detailRow('مبلغ سفارش', widget.order.amount.toString()),
                    const Divider(),
                            
                    _detailRow('وضعیت سفارش', widget.order.status.toString()),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () {
                context.pop(true);
              }, 
              child: Text('تأیید و بازگشت')
            ),
          ],
        ),
      ),
    );
  }

  Widget _detailRow(String title, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title),
        Text(value)
      ],
    );
  }
}