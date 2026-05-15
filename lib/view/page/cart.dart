import 'package:flutter/material.dart';
import 'package:food_delivery_order/view/page/proses.dart';

class CartPage extends StatelessWidget {
  final List<Map<String, dynamic>> orders = [
    {
      'name': 'Nasi Ayam Penyet',
      'qty': 1,
      'price': 10000,
      'image': 'assets/food_2.png',
    },
    {
      'name': 'Nasi Ayam Rendang',
      'qty': 2,
      'price': 20000,
      'image': 'assets/food_1.png',
    },
  ];

  CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    int total = orders.fold(0, (sum, item) => sum + item['price'] as int);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Pesanan',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Expanded(
              child: ListView.separated(
                itemCount: orders.length,
                separatorBuilder: (_, __) => const Divider(),
                itemBuilder: (context, index) {
                  var item = orders[index];
                  return Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          item['image'],
                          width: 50,
                          height: 50,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item['name'],
                              style:
                                  const TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text("${item['qty']}x"),
                          ],
                        ),
                      ),
                      Text(
                        "Rp. ${item['price']}",
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  );
                },
              ),
            ),
            const Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Total Harga",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  "Rp. $total",
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 45,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const ProcessPage(),
                    ),
                  );
                },
                child: const Text(
                  "PESAN",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
