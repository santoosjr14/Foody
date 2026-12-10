import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'checkout_widget.dart';

class CheckoutDetailsWidget extends StatelessWidget {
  const CheckoutDetailsWidget({
    super.key,
    required this.order,
    required this.taxes,
    required this.fees,
    required this.total,
  });

  final String order;
  final String taxes;
  final String fees;
  final String total;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CheckoutWidget(title: 'Order', price: order),
        Gap(10),
        CheckoutWidget(title: 'Taxes', price: taxes),
        Gap(10),
        CheckoutWidget(title: 'Delivery fees', price: fees),
        Gap(15),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Divider(
            color: Colors.grey.shade300,
            thickness: 1,
            height: 0.9,
            endIndent: 1,
            indent: 0.2,
            radius: BorderRadius.circular(20),
          ),
        ),
        Gap(15),
        CheckoutWidget(
          title: 'Total:',
          price: total,
          color: Colors.black87,
          size: 20,
        ),
        Gap(10),
        CheckoutWidget(
          title: 'Estimated delivery time:',
          price: '15 - 30 mins',
          color: Colors.black87,
          size: 13,
        ),
      ],
    );
  }
}
