import 'package:flutter/material.dart';
import 'package:mykpdrm/app/views/contacts.screen.dart';
import 'package:mykpdrm/app/views/home.screen.dart';
import 'package:mykpdrm/app/views/layout.screen.dart';
import 'package:mykpdrm/app/views/products.screen.dart';

class AppNavigationBar extends StatefulWidget {
  const AppNavigationBar({super.key});

  @override
  State<AppNavigationBar> createState() => _AppNavigationBarState();
}

class _AppNavigationBarState extends State<AppNavigationBar> {
  int currentPageIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: [
          const MyHomePage(title: 'Home'),
          const LayoutScreen(),
          const ContactScreen(),
          const ProductsScreen()
        ][currentPageIndex],
        bottomNavigationBar: NavigationBar(
          onDestinationSelected: (int index){
            setState(() {
              currentPageIndex = index;
            });
          },
          indicatorColor: Colors.blue,
          selectedIndex: currentPageIndex,
          destinations: const<Widget> [
            NavigationDestination(
              selectedIcon: Icon(Icons.home, color: Colors.white),
              icon: Icon(Icons.home_outlined),
              label: 'Home'
            ),
             NavigationDestination(
              selectedIcon: Icon(Icons.draw, color: Colors.white),
              icon: Icon(Icons.draw_outlined),
              label: 'Layout'
            ),
            NavigationDestination(
              selectedIcon: Icon(Icons.contacts, color: Colors.white),
              icon: Icon(Icons.contacts_outlined),
              label: 'Contacts'
            ),
            NavigationDestination(
              selectedIcon: Icon(Icons.shop, color: Colors.white),
              icon: Icon(Icons.shop_outlined),
              label: 'Products'
            )
          ]
        ),
      
    );
  }
}