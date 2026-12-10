import 'package:flutter/material.dart';
import 'package:foody2/features/cart/widgets/cart_item.dart';
import 'package:gap/gap.dart';

import '../../../shared/custom_button.dart';
import '../../../shared/custom_text.dart';
import '../../checkout/view/checkout_view.dart';

class CartView extends StatefulWidget {
  const CartView({super.key});

  @override
  State<CartView> createState() => _CartViewState();
}

class _CartViewState extends State<CartView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Gap(50),
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.only(top: 5, bottom: 10),
              scrollDirection: Axis.vertical,
              itemCount: 5,
              itemBuilder: (context, index) {
                return CartItem(
                  image: 'assets/imgs/wingpng.png',
                  title: 'title',
                  description: 'description',
                );
              },
            ),
          ),

          Padding(
            padding: EdgeInsetsGeometry.all(15),
            child: Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(text: 'Total', color: Colors.black, size: 18),
                    CustomText(text: '\$18.19', color: Colors.black, size: 25),
                  ],
                ),
                Spacer(),
                CustomButton(
                  text: 'Checkout',
                  ontap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => CheckoutView()),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
