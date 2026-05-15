import 'package:flutter/material.dart';
import 'package:food_delivery_order/components/mytextfield.dart';
import 'package:food_delivery_order/config/app_asset.dart';
import 'package:gap/gap.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmController.dispose();
    super.dispose();
  }

  void register() {
    final name = nameController.text.trim();
    final email = emailController.text.trim();
    final pass = passwordController.text.trim();
    final confirm = confirmController.text.trim();

    if (name.isEmpty || email.isEmpty || pass.isEmpty || confirm.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Semua field harus diisi!"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    if (pass != confirm) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Password dan konfirmasi tidak sama!"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Kalau semua valid
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Registrasi berhasil! Silakan login."),
        backgroundColor: Colors.green,
      ),
    );

    Future.delayed(const Duration(seconds: 1), () {
      Navigator.pop(context); // kembali ke login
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
              children: [
                const Gap(40),
                Image.asset(AppAssets.logo1, width: 60, height: 60),
                const Gap(40),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Buat Akun Baru",
                    style: TextStyle(
                      color: Colors.orange[700],
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const Gap(6),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Daftar untuk mulai memesan makanan favoritmu!",
                    style: TextStyle(color: Colors.black87, fontSize: 12),
                  ),
                ),
                const Gap(25),

                MyTextField(
                  textHint: 'Nama Lengkap',
                  icon: Icons.person_outline,
                  controller: nameController,
                ),
                const Gap(12),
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
                const Gap(12),
                MyTextField(
                  textHint: 'Konfirmasi Password',
                  icon: Icons.lock_outline,
                  controller: confirmController,
                ),
                const Gap(150),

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
                    onPressed: register,
                    child: const Text(
                      "DAFTAR",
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
