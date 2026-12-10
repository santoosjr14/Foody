import 'package:flutter/material.dart';
import 'package:foody2/shared/custom_text.dart';

class CustomTopping extends StatefulWidget {
  const CustomTopping({super.key, required this.title, required this.image});

  final String title;
  final String image;

  @override
  State<CustomTopping> createState() => _CustomToppingState();
}

class _CustomToppingState extends State<CustomTopping> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          height: 100,
          width: 100,
          decoration: BoxDecoration(
            color: Color(0xff3C2F2F),
            borderRadius: BorderRadius.circular(17),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 10, left: 5),
                child: CustomText(
                  text: widget.title,
                  weight: FontWeight.bold,
                  size: 16,
                ),
              ),
              Spacer(),
              Padding(
                padding: const EdgeInsets.only(bottom: 10, right: 5),
                child: CircleAvatar(
                  radius: 10,
                  backgroundColor: Colors.red,
                  child: Icon(Icons.add, color: Colors.white, size: 20),
                ),
              ),
            ],
          ),
        ),
        Positioned(
          top: -20,
          child: Container(
            height: 80,
            width: 100,
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.09),
                  blurRadius: 20,
                  spreadRadius: 5,
                  offset: const Offset(0, 4),
                ),
              ],
              color: Colors.white,
              borderRadius: BorderRadius.circular(17),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(17),
              child: Image.asset(widget.image, fit: BoxFit.contain),
            ),
          ),
        ),
      ],
    );
  }
}
