import 'package:flutter/material.dart';

import '../../../shared/custom_text.dart';

class PayMethodWidget extends StatelessWidget {
  const PayMethodWidget({
    super.key,
    required this.image,
    required this.text,
    required this.onChanged,
    required this.color,
  });

  final String image;
  final String text;
  final void Function(int?) onChanged;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        color: color,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 5.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Image.asset(image),
            CustomText(text: text, size: 20),
            RadioGroup<int>(
              groupValue: 1,
              onChanged: onChanged,
              child: Radio<int>(
                value: 1,
                fillColor: WidgetStateProperty.all(Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
