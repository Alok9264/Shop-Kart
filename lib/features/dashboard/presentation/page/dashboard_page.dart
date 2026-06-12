import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shop_kart/features/cart/allCartItems/presentation/page/all_cart_items.dart';
import 'package:shop_kart/features/home/presentation/page/home_page.dart';
import 'package:shop_kart/features/profile/presentation/page/profile_page.dart';
import '../../../category/allCategories/presentation/page/all_categories.dart';
import '../controller/dashboard_controller.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(DashboardController());
    const Color brandBlue = Color(0xFF0288D1);

    return Scaffold(
      backgroundColor: Colors.grey.shade300,
      body: PageView(
        controller: controller.pageController,
        onPageChanged: (position) {
          controller.updateIndex(position);
        },
        children: [HomePage(), AllCategories(), ProfilePage(), AllCartItems()],
      ),

      bottomNavigationBar: Obx(
        () => Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadiusGeometry.only(
              topRight: Radius.circular(15),
              topLeft: Radius.circular(15),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(.08),
                blurRadius: 20,
                offset: Offset(0, 8),
              ),
            ],
          ),

          child: ClipRRect(
            borderRadius: BorderRadiusGeometry.only(
              topRight: Radius.circular(15),
              topLeft: Radius.circular(15),
            ),
            child: BottomNavigationBar(
              currentIndex: controller.currentIndex.value,
              onTap: controller.animateToTab,
              type: BottomNavigationBarType.fixed,
              backgroundColor: Colors.white,
              selectedItemColor: brandBlue,
              unselectedItemColor: Colors.grey,
              items: [
                BottomNavigationBarItem(
                  icon: Icon(CupertinoIcons.home),
                  activeIcon: Icon(CupertinoIcons.house_fill),
                  label: "Home",
                ),
                BottomNavigationBarItem(
                  icon: Icon(CupertinoIcons.circle_grid_3x3),
                  activeIcon: Icon(CupertinoIcons.circle_grid_3x3_fill),
                  label: "Categories",
                ),
                BottomNavigationBarItem(
                  icon: Icon(CupertinoIcons.person),
                  activeIcon: Icon(CupertinoIcons.person_alt),
                  label: "Account",
                ),
                BottomNavigationBarItem(
                  icon: Icon(CupertinoIcons.cart),
                  activeIcon: Icon(CupertinoIcons.cart_fill),
                  label: "Cart",
                ),
              ],
            ),
          ),
        ),
      ),
      extendBody: true,
    );
  }
}
