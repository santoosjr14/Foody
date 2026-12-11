import 'package:flutter/material.dart';

class CustomText extends StatelessWidget {
  const CustomText({
    super.key,
    required this.text,
    this.size = 14,
    this.color = Colors.white,
    this.weight = FontWeight.w500,
    this.textAlign, //this.fontName,
  });

  final String text;
  final double? size;
  final Color? color;
  final FontWeight? weight;
  //final String? fontName;
  final TextAlign? textAlign;
  @override
  Widget build(BuildContext context) {
    return Text(
      textAlign: textAlign,
      textScaler: TextScaler.linear(1.0),
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      text,
      style: TextStyle(
        color: color,
        fontSize: size,
        fontWeight: weight,

        //fontFamily: '$fontName',
      ),
    );
  }
}
