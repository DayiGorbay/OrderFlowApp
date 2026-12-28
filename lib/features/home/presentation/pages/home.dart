import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:orderflow_app/features/home/models/order_item.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:orderflow_app/features/home/presentation/providers/orders_provider.dart';

class OrderFlowHome extends ConsumerStatefulWidget {
  const OrderFlowHome({super.key});

  @override 
  ConsumerState<OrderFlowHome> createState() => _OrderFlowHomeState();
}

class _OrderFlowHomeState extends ConsumerState<OrderFlowHome> {

  OrderStatus? _selectedStatus;

  final filters = <String, OrderStatus?>{
    'همه': null,
    'در انتظار': OrderStatus.pending,
    'تکمیل‌شده': OrderStatus.completed,
    'لغوشده': OrderStatus.cancelled,
  };

  @override
  Widget build(BuildContext context) {
    final allOrders = ref.watch(ordersProvider);
    final filteredOrders = _selectedStatus == null
        ? allOrders
        : allOrders.where((o) => o.status == _selectedStatus).toList();
    return Scaffold(
      body: RefreshIndicator(
        onRefresh: () async {
          await Future<void>.delayed(const Duration(seconds: 1));
        },
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            const SliverAppBar(
              title: Text('OrderFlow'),
              pinned: true,
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsetsGeometry.symmetric(horizontal: 10, vertical: 10),
                child: Wrap(
                  spacing: 8,
                  runSpacing: 10,
                  children: filters.entries.map((entry) {
                    final status = entry.value;

                    return FilterChip(
                      label: Text(entry.key),
                      selected: _selectedStatus == status,
                      onSelected: (_) {
                        setState(() {
                          _selectedStatus = status;
                        });
                      },
                    );
                  }).toList(),
                ),
              ),
            ),
            filteredOrders.isNotEmpty 
              ? 
                SliverPadding(
                  padding: EdgeInsetsGeometry.symmetric(horizontal: 10),
                  sliver: SliverList.separated(
                    itemCount: filteredOrders.length,
                    separatorBuilder: (context, index) => const SizedBox(height: 10,),
                    itemBuilder: (context, index) {
                      final order = filteredOrders[index];
                      return Card(
                        key: ValueKey(order.id),
                        clipBehavior: Clip.antiAlias,
                        child: InkWell(
                          onTap: () async {
                            final openDetail = await showModalBottomSheet<bool> (
                              context: context, 
                              isScrollControlled: true,
                              useSafeArea: true,
                              builder: (sheetContext) {
                                return Padding(
                                  padding: const EdgeInsets.all(12),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(order.title),

                                      const SizedBox(height: 16,),

                                      ElevatedButton(
                                        onPressed: () async {
                                          Navigator.pop(sheetContext, true);
                                        }, 
                                        child: Text('رفتن به جزئیات سفارش')
                                      ),

                                      const SizedBox(height: 16,),
                                    ],
                                  ),
                                );
                              },
                            );
                            if (!context.mounted || openDetail != true) return;

                            final confirmed = await context.push<bool>('/orders/${order.id}', extra: order);
                            if (!context.mounted) return;

                            if (confirmed == true) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text('سفارش ${order.id} با موفقیت تأیید شد.')),
                              );
                            }
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Row(
                              children: [
                                Stack(
                                  clipBehavior: Clip.none,
                                  children: [
                                    const CircleAvatar(radius: 24, child: Icon(Icons.verified_user_outlined),),
                                    Positioned(
                                      top: -4,
                                      right: -4,
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                        decoration: BoxDecoration(
                                          color: order.status == OrderStatus.completed ? Colors.lightGreen : (order.status == OrderStatus.cancelled ? Colors.redAccent : Colors.orange),
                                          shape: BoxShape.circle
                                        ),
                                        child: const Icon(Icons.check, size: 12,),
                                      ),
                                    )
                                  ],
                                ),
                                const SizedBox(width: 5,),
                                Expanded(
                                  child: Text (
                                    order.title,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                const SizedBox(width: 5,),
                                IconButton(icon: Icon(Icons.delete_outline), onPressed: () {
                                  ref.read(ordersProvider.notifier).deleteOrder(order.id);
                                },)
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                )
              :
                const SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(
                    child: Text('نتیجه‌ای یافت نشد...'),
                  ),
                ),
          ],
        ),
      ),
    );
  }
}