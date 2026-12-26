import 'package:flutter/material.dart';

class OrderFlowHome extends StatelessWidget {
  const OrderFlowHome({super.key});

  static const List<String> orders = ['سفارش', 'سفارش', 'سفارش', 'سفارش', 'سفارش', 'سفارش', 'سفارش', 'سفارش',];

  @override
  Widget build(BuildContext context) {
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
                  children: const [
                    Chip(label: Text('همه')),
                    Chip(label: Text('در انتظار')),
                    Chip(label: Text('تکمیل‌شده')),
                    Chip(label: Text('لغوشده')),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: EdgeInsetsGeometry.symmetric(horizontal: 10),
              sliver: SliverList.separated(
                itemCount: orders.length,
                separatorBuilder: (context, index) => const SizedBox(height: 10,),
                itemBuilder: (context, index) {
                  final order = orders[index];
                  return Card(
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      onTap: () async {
                        final result = await showModalBottomSheet<bool> (
                          context: context, 
                          isScrollControlled: true,
                          useSafeArea: true,
                          builder: (sheetContext) {
                            return Padding(
                              padding: const EdgeInsets.all(12),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(order),

                                  const SizedBox(height: 16,),

                                  ElevatedButton(
                                    onPressed: () {Navigator.pop(sheetContext, true);}, 
                                    child: Text('تأیید سفارش')
                                  ),

                                  const SizedBox(height: 16,),
                                ],
                              ),
                            );
                          },
                        );

                        if (!context.mounted) return;

                        if (result == true) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('سفارش ${index + 1} با موفقیت تأیید شد.'))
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
                                      color: Colors.lightGreen,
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
                                order,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}