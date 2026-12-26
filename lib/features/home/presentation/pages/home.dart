import 'package:flutter/material.dart';

class OrderFlowHome extends StatelessWidget {
  const OrderFlowHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   title: Text('OrderFlow App'),
      //   centerTitle: true,
      //   backgroundColor: Colors.white,
      // ),
      body: CustomScrollView(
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
              itemCount: 22,
              separatorBuilder: (context, index) => const SizedBox(height: 10,),
              itemBuilder: (context, index) => Card(
                child: Row(
                  children: [
                    Expanded(
                      child: Text (
                        'این یک متن آزمایشی بسیار بلند است. تست تست تست تست تست است.',
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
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
                    )
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}