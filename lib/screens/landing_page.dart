import 'package:flutter/material.dart';
import 'package:food_app/screens/navbar.dart';

class landing_page extends StatefulWidget {
  const landing_page({super.key});

  @override
  State<landing_page> createState() => _landing_pageState();
}

class _landing_pageState extends State<landing_page> {
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pushReplacement(
  context,
  PageRouteBuilder(
    pageBuilder: (_, __, ___) => const navbar(),
    transitionsBuilder: (_, animation, __, child) {
      return FadeTransition(opacity: animation, child: child);
    },
    transitionDuration: const Duration(milliseconds: 1000),
  ),
);

    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFF593c),
      body: Stack(children: [
        Center(
          child: Image.asset("lib/assets/Logo - Oroshi.png"),
        ),
        Positioned(
            top: 640, left: -23, child: Image.asset("lib/assets/Image.png"))
      ]),
    );
  }
}
