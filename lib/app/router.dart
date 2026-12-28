import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:orderflow_app/features/home/models/order_item.dart';
import 'package:orderflow_app/features/home/presentation/pages/home.dart';
import 'package:orderflow_app/features/home/presentation/pages/order_detail_page.dart';

final appRouter = GoRouter(
  initialLocation: '/orders',
  routes: [
    GoRoute(
      path: '/orders',
      builder: (context, state) => const OrderFlowHome(),
    ),
    GoRoute(
      path: '/orders/:id',
      builder: (context, state) {
        final id = int.tryParse(state.pathParameters['id'] ?? '');

        final extraOrder = state.extra is OrderItem ? state.extra as OrderItem : null;

        OrderItem? order = extraOrder;
        if (order == null && id != null) {
          final matches = orders.where((o) => o.id == id);
          if (matches.isNotEmpty) {
            order = matches.first;
          }
        }

        if (order == null) {
          return const Scaffold(
            body: Center(child: Text('سفارش پیدا نشد')),
          );
        }

        return OrderDetailPage(
          orderId: order.id.toString(),
          order: order,
        );
      },
    ),
  ],
);