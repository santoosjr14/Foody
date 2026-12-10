import 'package:flutter/material.dart';
import 'package:foody2/shared/custom_text.dart';

class CustomBtn extends StatelessWidget {
  const CustomBtn({
    super.key,
    this.ontap,
    required this.text,
    this.color = const Color.fromARGB(255, 6, 154, 38),
    this.borderColor = Colors.white,
    this.height = 55,
    this.textColor = Colors.white,
    this.textSize = 18,
  });

  final Function()? ontap;
  final String text;
  final Color color;
  final Color borderColor;
  final double height;
  final Color textColor;
  final double textSize;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: GestureDetector(
        onTap: ontap,
        child: Container(
          height: height,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: borderColor),
            color: color,
          ),
          child: Center(
            child: CustomText(
              text: text,
              color: textColor,
              size: textSize,
              weight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
