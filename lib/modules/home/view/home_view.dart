import 'package:flutter/material.dart';
import 'package:cashier_app/shared/widget/carousel/carousel.dart';
import 'package:cashier_app/shared/widget/grid/grid.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("POS"),
        elevation: 0,
      ),
      backgroundColor: Colors.grey[100],
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 12),

            // 🔹 Banner (FIXED HEIGHT)
            Container(
              height: 140,
              margin: const EdgeInsets.symmetric(horizontal: 12),
              child: const BannerCarousel(),
            ),

            const SizedBox(height: 12),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Column(
                children: [
                
                  const SizedBox(height: 16),

                  // 🔹 Grid Menu (POS focused)
                  QGridMenu(
                    items: [
                      {
                        "label": "Product",
                        "icon": Icons.inventory_2,
                        "color": Colors.blue,
                        // "view": FavoriteView(),
                      },
                      {
                        "label": "Purchase",
                        "icon": Icons.shopping_cart,
                        "color": Colors.orange,
                        // "view": FavoriteView(),
                      },
                      {
                        "label": "Sales",
                        "icon": Icons.point_of_sale,
                        "color": Colors.green,
                        // "view": FavoriteView(),
                      },
                      {
                        "label": "Stock",
                        "icon": Icons.assessment,
                        "color": Colors.purple,
                        // "view": FavoriteView(),
                      },
                      {
                        "label": "Sales Report",
                        "icon": Icons.bar_chart,
                        "color": Colors.red,
                        // "view": FavoriteView(),
                      },
                    ],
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