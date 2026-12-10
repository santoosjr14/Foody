import 'package:flutter/widgets.dart';

import '../core/constants/app_colors.dart';
import 'custom_text.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.text,
    this.width = 160,
    this.height = 60,
    this.ontap,
    this.color,
  });

  final Color? color;
  final String text;
  final double? width;
  final double? height;
  final Function()? ontap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ontap,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: color ?? AppColors.primryColor,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Center(child: CustomText(text: text, size: 18)),
      ),
    );
  }
}
