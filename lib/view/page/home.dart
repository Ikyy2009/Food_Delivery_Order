import 'package:flutter/material.dart';
import 'package:food_delivery_order/view/page/account.dart';
import 'package:food_delivery_order/view/page/category.dart';
import 'package:food_delivery_order/view/page/history.dart';
import 'package:food_delivery_order/view/page/searct.dart';
import 'package:get/get.dart';
import 'package:food_delivery_order/controller/food_controller.dart';
import 'package:food_delivery_order/model/food_model.dart';
import 'package:food_delivery_order/view/widget/card_food.dart';
import 'package:zoom_tap_animation/zoom_tap_animation.dart';
import 'package:gap/gap.dart';


class HomePage extends StatelessWidget {
  HomePage({super.key});

  final FoodController foodController = Get.put(FoodController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Container(
          margin: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Selalu Ada Rasa Baru\nUntuk Dicoba!',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              const Gap(15),

              // 🔍 Search Bar
              GestureDetector(
                onTap: () {
                  Get.to(() => SearchResultPage());
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Row(
                    children: [
                      Expanded(
                        child: TextField(
                          enabled: false,
                          decoration: InputDecoration(
                            hintText: 'Mau makan apa hari ini?',
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                      Icon(Icons.search),
                    ],
                  ),
                ),
              ),
              const Gap(20),

              // 🔸 Judul Rekomendasi & Link ke Kategori
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Rekomendasi',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  GestureDetector(
                    onTap: () {
                      Get.to(() => CategoryPage());
                    },
                    child: const Text(
                      'Lihat Kategori',
                      style: TextStyle(
                        color: Colors.orange,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const Gap(10),

              // 🍱 Grid Daftar Makanan
              Expanded(
                child: GridView.builder(
                  padding: EdgeInsets.zero,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 15,
                    crossAxisSpacing: 15,
                    childAspectRatio: 0.75,
                  ),
                  itemCount: itemfood.length,
                  itemBuilder: (context, index) {
                    return ZoomTapAnimation(
                      onTap: () {
                        foodController.openDetailsPage(itemfood[index]);
                      },
                      child: CardFood(
                        img: itemfood[index].img,
                        nama: itemfood[index].nama,
                        harga: itemfood[index].harga,
                        ratting: itemfood[index].ratting,
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),

      // 🔻 Bottom Navigation Bar
      bottomNavigationBar: _buildBottomNavBar(0, context),
    );
  }

  // Fungsi Navigasi Bawah (sama kayak di History & Account)
  Widget _buildBottomNavBar(int currentIndex, BuildContext context) {
    return BottomNavigationBar(
      backgroundColor: Colors.orange,
      selectedItemColor: Colors.white,
      unselectedItemColor: Colors.white70,
      currentIndex: 0,
      showSelectedLabels: false,
      showUnselectedLabels: false,
      onTap: (index) {
        if (index == currentIndex) return;
        switch (index) {
          case 0:
            // halaman sekarang
            break;
          case 1:
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const HistoryPage()),
            );
            break;
          case 2:
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const AccountPage()),
            );
            break;
        }
      },
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: ''),
        BottomNavigationBarItem(icon: Icon(Icons.shopping_bag), label: ''),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: ''),
      ],
    );
  }
}
