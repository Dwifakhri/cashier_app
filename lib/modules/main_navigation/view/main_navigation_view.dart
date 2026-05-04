import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../home/view/home_view.dart';
// import '../../new_sale/view/new_sale_view.dart';
import '../../product/view/product_view.dart';
// import '../../reports/view/reports_view.dart';
import '../../profile/view/profile_view.dart';
import '../controller/main_navigation_controller.dart'; 




class MainNavigation extends StatelessWidget {
  const MainNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<MainNavigationController>();
    final List<Widget> pages = const [
      HomePage(),
      // NewSalePage(),
      ProductsPage(),
      // ReportsPage(),
      ProfilePage(),
    ];
    return Scaffold(
      body: pages[controller.currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: controller.currentIndex,
        onTap: controller.changeIndex,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          // BottomNavigationBarItem(
          //   icon: Icon(Icons.point_of_sale),
          //   label: 'New Sale',
          // ),
          BottomNavigationBarItem(
            icon: Icon(Icons.inventory),
            label: 'Products',
          ),
          // BottomNavigationBarItem(
          //   icon: Icon(Icons.bar_chart),
          //   label: 'Report',
          // ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',            
          ),
        ],
      ),
    );
  }
  
}

