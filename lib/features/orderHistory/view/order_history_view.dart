import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../widgets/order_item.dart';

class OrderHistoryView extends StatelessWidget {
  const OrderHistoryView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Gap(30),
          Expanded(
            child: ListView.builder(
              itemCount: 5,
              itemBuilder: (context, index) {
                return OrderItem(
                  title: 'Hamburger Cheeseburger',
                  qty: '3X',
                  price: '20',
                  image: 'assets/imgs/1.png',
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
