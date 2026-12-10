import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:foody2/core/constants/app_colors.dart';
import 'package:foody2/features/auth/view/profile_view.dart';
import 'package:foody2/features/cart/view/cart_view.dart';
import 'package:foody2/features/home/view/home_view.dart';
import 'package:foody2/features/orderHistory/view/order_history_view.dart';

class Root extends StatefulWidget {
  const Root({super.key});

  @override
  State<Root> createState() => _RootState();
}

class _RootState extends State<Root> {
  final PageController controller = PageController();

  final List<Widget> scrrens = [
    HomeView(),
    CartView(),
    OrderHistoryView(),
    ProfileView(),
  ];

  int currentScreen = 0;

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isProfile = currentScreen == 3;

    return Scaffold(
      backgroundColor: isProfile ? AppColors.primryColor : Colors.white,

      body: PageView(
        controller: controller,
        allowImplicitScrolling: true,
        physics: const AlwaysScrollableScrollPhysics(),
        children: scrrens,
        onPageChanged: (v) {
          setState(() {
            currentScreen = v;
          });
        },
      ),

      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(13),
        decoration: BoxDecoration(
          color: isProfile ? Colors.white : AppColors.primryColor,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: SafeArea(
          child: BottomNavigationBar(
            elevation: 0,
            type: BottomNavigationBarType.fixed,

            selectedItemColor: isProfile ? AppColors.primryColor : Colors.white,

            unselectedItemColor: isProfile
                ? Colors.grey.shade900
                : Colors.grey.shade400,

            currentIndex: currentScreen,

            onTap: (value) {
              setState(() {
                currentScreen = value;
              });

              controller.jumpToPage(value);
            },

            backgroundColor: Colors.transparent,

            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
              BottomNavigationBarItem(
                icon: Icon(Icons.shopping_cart),
                label: 'Cart',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.local_restaurant_outlined),
                label: 'Order History',
              ),
              BottomNavigationBarItem(
                icon: Icon(CupertinoIcons.profile_circled),
                label: 'Profile',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
