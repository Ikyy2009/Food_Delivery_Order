// import 'package:flutter/material.dart';
// import 'package:food_delivery_order/view/page/account.dart';
// import 'package:food_delivery_order/view/page/history.dart';
// import 'package:food_delivery_order/view/page/home.dart';


// class MainNavigation extends StatefulWidget {
//   const MainNavigation({super.key});

//   @override
//   State<MainNavigation> createState() => _MainNavigationState();
// }

// class _MainNavigationState extends State<MainNavigation> {
//   int currentIndex = 0;
//   final pages = [HomePage(), const HistoryPage(), const AccountPage()];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: pages[currentIndex],
//       bottomNavigationBar: BottomNavigationBar(
//         backgroundColor: Colors.orange,
//         selectedItemColor: Colors.white,
//         unselectedItemColor: Colors.white70,
//         currentIndex: currentIndex,
//         onTap: (index) {
//           setState(() => currentIndex = index);
//         },
//         items: const [
//           BottomNavigationBarItem(icon: Icon(Icons.home), label: ''),
//           BottomNavigationBarItem(icon: Icon(Icons.history), label: ''),
//           BottomNavigationBarItem(icon: Icon(Icons.person), label: ''),
//         ],
//       ),
//     );
//   }
// }
