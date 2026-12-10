import 'package:flutter/material.dart';
import 'package:foody2/shared/custom_text.dart';
import 'package:gap/gap.dart';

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
              Center(child: Image.asset(image, width: 100, fit: BoxFit.cover)),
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
