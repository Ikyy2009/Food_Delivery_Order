import 'package:flutter/material.dart';
import 'package:food_delivery_order/view/login_page.dart';
import 'package:food_delivery_order/view/page/home.dart';
import 'package:food_delivery_order/view/register_page.dart';
import 'package:get/get.dart';
void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

@override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginPage(),
        '/register': (context) => RegisterPage(),
        '/home': (context) => HomePage()
      },
    );
  }
}