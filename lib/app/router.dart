import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:orderflow_app/features/home/models/order_item.dart';
import 'package:orderflow_app/features/home/presentation/pages/home.dart';
import 'package:orderflow_app/features/home/presentation/pages/order_detail_page.dart';

final appRouter = GoRouter(
  initialLocation: '/orders',
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return Scaffold(
          body: navigationShell,
          bottomNavigationBar: NavigationBar(
            selectedIndex: navigationShell.currentIndex,
            onDestinationSelected: (index) {
              navigationShell.goBranch(
                index,
                initialLocation: index == navigationShell.currentIndex,
              );
            },
            destinations: const [
              NavigationDestination(icon: Icon(Icons.list_alt), label: 'سفارش‌ها'),
              NavigationDestination(icon: Icon(Icons.person_outline), label: 'پروفایل'),
            ],
          ),
        );
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/orders',
              builder: (context, state) => const OrderFlowHome(),
              routes: [
                // صفحه ثبت سفارش جدید: آدرسش می‌شود /orders/create
                GoRoute(
                  path: 'create',
                  builder: (context, state) => const CreateOrderPage(),
                ),
                // صفحه جزئیات: آدرسش می‌شود /orders/:id
                GoRoute(
                  path: ':id',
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
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/profile',
              builder: (context, state) => const ProfilePage(),
            ),
          ],
        ),
      ],
    )
  ],
);