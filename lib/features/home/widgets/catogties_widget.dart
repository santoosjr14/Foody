import 'package:flutter/material.dart';
import 'package:foody2/core/constants/app_colors.dart';
import 'package:foody2/shared/custom_text.dart';

class CatogtiesWidget extends StatefulWidget {
  const CatogtiesWidget({super.key});

  @override
  State<CatogtiesWidget> createState() => _CatogtiesWidgetState();
}

class _CatogtiesWidgetState extends State<CatogtiesWidget> {
  List<Map> homeCategories = [
    {"title": "All"},
    {"title": "Combos"},
    {"title": "Sliders"},
    {"title": "Classic"},
    {"title": "Foody"},
  ];

  int inSelected = 0;
  
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(homeCategories.length, ((index) {
                    final cattogry = homeCategories[index];
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          inSelected = index;
                        });
                      },
                      child: Container(
                        margin: EdgeInsets.all(4),
                        width: 80,
                        decoration: BoxDecoration(
                          color: inSelected != index
                              ? Color.fromARGB(255, 228, 228, 229)
                              : AppColors.primryColor,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Center(
                            child: CustomText(
                              text: cattogry["title"],
                              color: inSelected != index
                                  ? Colors.grey.shade800
                                  : Colors.white,
                            ),
                          ),
                        ),
                      ),
                    );
                  })),
                ),
              );
  }
}