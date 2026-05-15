import 'package:flutter/material.dart';
import 'package:food_delivery_order/view/page/home.dart';

class ProcessPage extends StatelessWidget {
  const ProcessPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Proses Pemesanan',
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
            Image.asset('proses.png', height: 300),
            const SizedBox(height: 20),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Status",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            const Text("Pesanan diterima"),
            const SizedBox(height: 10),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Estimasi Waktu",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            const Text("15–20 Menit"),
            const SizedBox(height: 10),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Pengantar",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            const ListTile(
              leading: CircleAvatar(backgroundImage: AssetImage('driver.png')),
              title: Text(
                "Nama Driver",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text("F 2124 YO"),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 45,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => HomePage(),
                    ),
                  );
                },
                child: const Text(
                  "SELESAI",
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
