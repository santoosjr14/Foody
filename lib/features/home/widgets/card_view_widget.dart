import 'package:flutter/material.dart';
import 'package:foody2/shared/custom_text.dart';
import 'package:gap/gap.dart';

import '../../../shared/shadow_widget.dart';

class CardWidget extends StatelessWidget {
  const CardWidget({
    super.key,
    required this.image,
    required this.title,
    required this.decoration,
    required this.rate,
  });

  final String image;
  final String title;
  final String decoration;
  final String rate;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 195,
      width: 175,
      child: Card(
        color: Colors.white,
        elevation: 3,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Stack(
                  alignment: Alignment.bottomCenter,
                  clipBehavior: Clip.none,
                  children: [
                    const Positioned(
                      bottom: -7,
                      child: BurgerFloorShadow(width: 180, height: 45),
                    ),
                    Image.asset(image, width: 100, fit: BoxFit.contain),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: title,
                    color: Colors.black87,
                    weight: FontWeight.bold,
                  ),
                  CustomText(text: decoration, color: Colors.grey.shade600),
                  Gap(3),
                  CustomText(
                    text: '⭐ $rate',
                    color: Colors.black87,
                    weight: FontWeight.bold,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
