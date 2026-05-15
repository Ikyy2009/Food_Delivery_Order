
import 'package:flutter/material.dart';
import 'package:food_delivery_order/config/app_asset.dart';
import 'package:food_delivery_order/view/page/home.dart';
import 'package:food_delivery_order/view/register_page.dart';
import 'package:gap/gap.dart';
import 'package:food_delivery_order/components/mytextfield.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void login() {
    emailController.text.trim();
    passwordController.text.trim();

    // final email = emailController.text.trim();
    // final password = passwordController.text.trim();

    // if (email.isEmpty || password.isEmpty) {
    //   ScaffoldMessenger.of(context).showSnackBar(
    //     const SnackBar(
    //       content: Text('Email dan password tidak boleh kosong!'),
    //       backgroundColor: Colors.red,
    //     ),
    //   );
    //   return;
    // }
    
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Login berhasil!'),
        backgroundColor: Colors.green,
      ),
    );

    Future.delayed(const Duration(seconds: 1), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomePage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: Center(
        child: Container(
          width: 350,
          padding: const EdgeInsets.all(25),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
          ),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Gap(40),

                // Logo
                Image.asset(
                  AppAssets.logo1,
                  width: 60,
                  height: 60,
                ),
                const Gap(40),

                Align(
                  alignment: Alignment.centerLeft,
                  child: const Text(
                    "Selamat Datang\ndi Food Order",
                    style: TextStyle(
                      color: Colors.orange,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const Gap(6),

                Align(
                  alignment: Alignment.centerLeft,
                  child: const Text(
                    "Nikmati kemudahan memesan\ndari mana saja!",
                    style: TextStyle(
                      color: Colors.black87,
                      fontSize: 12,
                    ),
                  ),
                ),
                const Gap(25),

                MyTextField(
                  textHint: 'Email',
                  icon: Icons.email_outlined,
                  controller: emailController,
                ),
                const Gap(12),

                MyTextField(
                  textHint: 'Password',
                  icon: Icons.lock_outline,
                  controller: passwordController,
                ),
                const Gap(15),

                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    const Text(
                      "Belum punya akun?",
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(width: 5),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const RegisterPage(),
                          ),
                        );
                      },
                      child: const Text(
                        "Register",
                        style: TextStyle(
                          color: Colors.orange,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
                const Gap(180),

                SizedBox(
                  width: double.infinity,
                  height: 45,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                    onPressed: login, 
                    child: const Text(
                      "MASUK",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const Gap(20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
