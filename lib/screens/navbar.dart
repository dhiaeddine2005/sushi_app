import 'package:flutter/material.dart';
import 'package:food_app/screens/home_page.dart';
import 'package:food_app/screens/menu.dart';
import 'package:food_app/screens/orders.dart';
import 'package:food_app/screens/profil.dart';

class navbar extends StatefulWidget {
  const navbar({super.key});
  
  @override
  State<navbar> createState() => _navbarState();
}

class _navbarState extends State<navbar> {
  selectpage(index) {
    setState(() {
    selectedindex = index;  
    });
    
  }
  int selectedindex = 0;
  List<Widget> pages = [home_page(), Menu(), Orders(), Profil()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[selectedindex],
      bottomNavigationBar: BottomNavigationBar(
        showUnselectedLabels: true,
          onTap: selectpage,
          backgroundColor: Colors.white,
          selectedItemColor: Color(0xffff593c),
          unselectedItemColor: Color(0xff8e8e93),
          currentIndex: selectedindex,
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home_outlined),activeIcon:Icon(Icons.home) ,label:  "home" ),
            BottomNavigationBarItem(icon: Icon(Icons.restaurant_menu_outlined),activeIcon:  Icon(Icons.restaurant_menu),label: "menu" ),
            BottomNavigationBarItem(icon: Icon(Icons.list_alt_outlined),activeIcon: Icon(Icons.list_alt),label: "orders" ),
            BottomNavigationBarItem(icon: Icon(Icons.person_outlined),activeIcon: Icon(Icons.person),label: "profil" ),
          ]),
    );
  }
}
