import 'package:flutter/material.dart';
import 'package:foody2/features/product/widgets/custom_slider.dart';
import 'package:foody2/shared/custom_text.dart';
import 'package:gap/gap.dart';

import '../../../shared/custom_button.dart';
import '../widgets/custom_topping.dart';

class ProductView extends StatefulWidget {
  const ProductView({super.key});

  @override
  State<ProductView> createState() => _ProductViewState();
}

class _ProductViewState extends State<ProductView> {
  late double value = 0.5;

  List<Map> toppings = [
    {"title": "Tomato", "image": "assets/imgs/test_images/topping/Tomato.png"},
    {
      "title": "Pickles",
      "image": "assets/imgs/test_images/topping/Pickles.png",
    },
    {"title": "Onions", "image": "assets/imgs/test_images/topping/Onions.png"},
    {"title": "Bacons", "image": "assets/imgs/test_images/topping/Bacons.png"},
  ];

  List<Map> sideOptions = [
    {
      "title": "Coleslaw",
      "image": "assets/imgs/test_images/side_options/Coleslaw.png",
    },
    {
      "title": "fries",
      "image": "assets/imgs/test_images/side_options/fries.png",
    },
    {
      "title": "Onion",
      "image": "assets/imgs/test_images/side_options/Onion.png",
    },
    {
      "title": "Salad",
      "image": "assets/imgs/test_images/side_options/Salad.png",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.white),
      body: Padding(
        padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 15),
                    child: Image.asset(
                      'assets/imgs/pngdeteils.png',
                      width: 135,
                    ),
                  ),
                  Spacer(),
                  Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(right: 10),
                        child: RichText(
                          text: TextSpan(
                            style: TextStyle(fontSize: 16, color: Colors.black),
                            children: [
                              TextSpan(
                                text: ' Customize ',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              TextSpan(
                                text: 'Your Burger\n to Your Tastes. Ultimate\n Experience',
                              ),
                            ],
                          ),
                        ),
                      ),
                      CustomSlider(
                        value: value,
                        onChanged: (v) {
                          setState(() {
                            value = v;
                            // ignore: avoid_print
                            print(value);
                          });
                        },
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [Text('🥶'), Gap(120), Text('🌶️')],
                      ),
                    ],
                  ),
                ],
              ),
              Gap(30),
              CustomText(text: 'Toppings', color: Colors.black87, size: 18),
              Gap(29),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                clipBehavior: Clip.none,
                child: Row(
                  spacing: 15,
                  children: List.generate(toppings.length, ((index) {
                    final topping = toppings[index];
                    return CustomTopping(
                      title: topping["title"],
                      image: topping["image"],
                    );
                  })),
                ),
              ),
              Gap(30),
              CustomText(text: 'Side options', color: Colors.black87, size: 18),
              Gap(29),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                clipBehavior: Clip.none,
                child: Row(
                  spacing: 15,
                  children: List.generate(sideOptions.length, ((index) {
                    final sideOption = sideOptions[index];
                    return CustomTopping(
                      title: sideOption["title"],
                      image: sideOption["image"],
                    );
                  })),
                ),
              ),
              Gap(25),

              Gap(400),
            ],
          ),
        ),
      ),
      bottomSheet: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: Color(0xffF3F4F6),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(25),
            topRight: Radius.circular(25),
          ),
          boxShadow: [
            BoxShadow(
              offset: Offset(3, 4),
              blurRadius: 8,
              color: Colors.black,
              spreadRadius: 0.3,
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: SizedBox(
              height: 80,
              child: Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomText(text: 'Total', color: Colors.black, size: 18),
                      CustomText(
                        text: '\$18.19',
                        color: Colors.black,
                        size: 25,
                      ),
                    ],
                  ),
                  Spacer(),
                  CustomButton(text: 'Add To Cart'),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
