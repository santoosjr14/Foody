import 'package:flutter/material.dart';
import 'package:foody2/features/home/widgets/card_view_widget.dart';
import 'package:foody2/features/home/widgets/catogties_widget.dart';
import 'package:foody2/features/home/widgets/search_widget.dart';
import 'package:foody2/features/home/widgets/username_header.dart';
import 'package:foody2/features/product/view/product_view.dart';
import 'package:gap/gap.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Column(
            children: [
              Gap(50),

              ///Header
              UsernameHeader(),
              Gap(20),

              ///search
              SearchWidget(),
              Gap(20),

              ///Catogries
              CatogtiesWidget(),

              ///Card
              Expanded(
                child: GridView.builder(
                  itemCount: 6,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisExtent: 205,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                  ),
                  itemBuilder: ((context, index) {
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ProductView(),
                          ),
                        );
                      },
                      child: CardWidget(
                        image: 'assets/imgs/1.png',
                        title: 'Cheeseburger',
                        decoration: 'Wendy\'s Burger',
                        rate: '4.9',
                      ),
                    );
                  }),
                ),
              ),
              Gap(10),
            ],
          ),
        ),
      ),
    );
  }
}
