import 'package:flutter/material.dart';
import 'package:foody2/core/constants/app_colors.dart';
import 'package:foody2/shared/custom_text.dart';
import 'package:gap/gap.dart';

import '../../../shared/custom_button.dart';
import '../widgets/checkout_details_widget.dart';

class CheckoutView extends StatefulWidget {
  const CheckoutView({super.key});

  @override
  State<CheckoutView> createState() => _CheckoutViewState();
}

class _CheckoutViewState extends State<CheckoutView> {
  String selectedValue = 'cash';
  bool checkboxV = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.white),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(text: 'Order summary', color: Colors.black, size: 22),
            Gap(20),
            CheckoutDetailsWidget(
              order: '16.48',
              taxes: '1.5',
              fees: '0.30',
              total: '18.5',
            ),
            Gap(40),
            CustomText(text: 'Payment methods', color: Colors.black, size: 22),
            Gap(20),

            RadioGroup<String>(
              groupValue: selectedValue,
              onChanged: (v) {
                setState(() {
                  selectedValue = v!;
                });
              },
              child: Column(
                children: [
                  /// Cash
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedValue = 'cash';
                      });
                    },
                    child: Container(
                      height: 80,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(25),
                        color: selectedValue == 'cash'
                            ? const Color(0xff3C2F2F)
                            : Color(0xffF3F4F6),
                        boxShadow: [
                          BoxShadow(
                            offset: Offset(2, 3),
                            blurRadius: 1,
                            color: Colors.grey.shade400,
                            spreadRadius: 0,
                          ),
                        ],
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20.0),
                        child: Row(
                          children: [
                            Image.asset('assets/imgs/pay.png', width: 60),
                            Gap(15),
                            CustomText(
                              text: 'Cash on Delivery',
                              size: 20,
                              weight: FontWeight.bold,
                              color: selectedValue == 'cash'
                                  ? Colors.white
                                  : AppColors.primryColor,
                            ),
                            Spacer(),
                            Radio<String>(
                              value: 'cash',
                              fillColor: WidgetStateProperty.all(
                                selectedValue == 'cash'
                                    ? Colors.white
                                    : AppColors.primryColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  Gap(20),

                  /// Visa
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedValue = 'visa';
                      });
                    },
                    child: Container(
                      height: 80,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(25),
                        color: selectedValue == 'visa'
                            ? Colors.blue.shade900
                            : Color(0xffF3F4F6),
                        boxShadow: [
                          BoxShadow(
                            offset: Offset(2, 3),
                            blurRadius: 1,
                            color: Colors.grey.shade300,
                            spreadRadius: 0,
                          ),
                        ],
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20.0),
                        child: Row(
                          children: [
                            Image.asset(
                              'assets/imgs/cash.png',
                              width: 65,
                              color: selectedValue == 'visa'
                                  ? Colors.white
                                  : Colors.blue.shade800,
                            ),
                            Gap(15),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                CustomText(
                                  text: 'Debit card',
                                  size: 14,
                                  color: selectedValue == 'visa'
                                      ? Colors.white
                                      : Colors.black87,
                                ),
                                Gap(5),
                                CustomText(
                                  text: '3566 **** **** 0505',
                                  size: 14,
                                  color: Colors.grey.shade600,
                                ),
                              ],
                            ),
                            Spacer(),
                            Radio<String>(
                              value: 'visa',
                              fillColor: WidgetStateProperty.all(
                                selectedValue == 'visa'
                                    ? Colors.white
                                    : Colors.blue.shade900,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Gap(3),
            Row(
              children: [
                Gap(5),
                Checkbox(
                  value: checkboxV,
                  activeColor: Color(0xffEF2A39),
                  onChanged: (v) {
                    setState(() {
                      checkboxV = v!;
                    });
                  },
                ),
                CustomText(
                  text: 'Save card details for future payments',
                  color: Colors.grey.shade500,
                ),
              ],
            ),

            Gap(10),

            /// Total
            Padding(
              padding: EdgeInsetsGeometry.all(15),
              child: Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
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
                  CustomButton(
                    text: 'Pay Now',
                    ontap: () {
                      return showDialog(
                        context: context,
                        builder: (_) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 30,
                              vertical: 240,
                            ),
                            child: Material(
                              type: MaterialType.transparency,
                              child: Container(
                                width: 100,
                                height: 100,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(25),
                                  color: Colors.white,
                                  boxShadow: [
                                    BoxShadow(
                                      offset: Offset(1, 0.5),
                                      blurRadius: 20,
                                      color: Colors.black,
                                      spreadRadius: 0.5,
                                    ),
                                  ],
                                ),
                                child: Column(
                                  children: [
                                    Gap(20),
                                    CircleAvatar(
                                      radius: 35,
                                      backgroundColor: AppColors.primryColor,
                                      child: Icon(
                                        size: 60,
                                        Icons.check_outlined,
                                        color: Colors.white,
                                      ),
                                    ),
                                    Gap(1),
                                    CustomText(
                                      text: 'Success !',
                                      color: AppColors.primryColor,
                                      size: 23,
                                      weight: FontWeight.bold,
                                    ),
                                    Gap(5),
                                    CustomText(
                                      textAlign: TextAlign.center,
                                      text: 'Your payment was successful.\n A receipt for this purchase has\n been sent to your email.',
                                      color: Colors.grey.shade500,
                                    ),
                                    Gap(20),
                                    GestureDetector(
                                      onTap: () => Navigator.pop(context),
                                      child: CustomButton(text: 'Go Back'),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
