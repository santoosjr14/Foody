import 'package:flutter/material.dart';
import 'package:foody2/core/constants/app_colors.dart';

class CustomSlider extends StatefulWidget {
  const CustomSlider({super.key, required this.value, required this.onChanged});
  
  final double value;
  final ValueChanged<double> onChanged;

  @override
  State<CustomSlider> createState() => _CustomSliderState();
}

class _CustomSliderState extends State<CustomSlider> {
  
  @override
  Widget build(BuildContext context) {
    return Slider(
      min: 0.0,
      max: 1,
      value:widget.value,
      onChanged:widget.onChanged,
      activeColor: AppColors.primryColor,
    );
  }
}
