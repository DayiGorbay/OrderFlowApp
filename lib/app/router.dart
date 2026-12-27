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

        final matchingOrders = orders.where(
          (order) => order.id == id,
        ).toList();

        if (id == null || matchingOrders.isEmpty) {
          return const Scaffold(
            body: Center(
              child: Text('سفارش پیدا نشد'),
            ),
          );
        }

        final order = matchingOrders.first;

        return OrderDetailPage(
          orderId: id.toString(),
          order: order,
        );
      },
    ),
  ],
);