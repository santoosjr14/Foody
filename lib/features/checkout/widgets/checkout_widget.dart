import 'package:flutter/material.dart';
import 'package:foody2/shared/custom_text.dart';

class CheckoutWidget extends StatelessWidget {
  const CheckoutWidget({
    super.key,
    required this.title,
    required this.price,
    this.color = const Color(0xff7D7D7D),
    this.size = 20,
  });

  final String title;
  final String price;
  final Color? color;
  final double? size;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CustomText(text: title, color: color, size: size),
          CustomText(text: '\$$price', color: color, size: size),
        ],
      ),
    );
  }
}
//Color(0xff7D7D7D)
//16
