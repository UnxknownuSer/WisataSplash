import 'dart:async';
import 'package:flutter/material.dart';
import 'package:wisatpong/ui/login_page.dart';

class SplashScreenPage extends StatefulWidget {
  const SplashScreenPage({super.key});

  @override
  State<SplashScreenPage> createState() => SplashScreenPageState();
}

class SplashScreenPageState extends State<SplashScreenPage> {

  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 9), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginPage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;

    return Scaffold(
      body: Container(
        width: size.width,
        height: size.height,
        decoration: const BoxDecoration(
        ),
        child: const Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image(
              image: AssetImage("assets/image/ts.gif"),
              width: 200,
              height: 200,
              fit: BoxFit.cover,
            ),
            SizedBox(height: 20),
            Text(
              "Aplikasi wisata ",
              style: TextStyle(
                fontSize: 30,
                color: Colors.white,
                fontFamily: "EquilibriumSerif",
                shadows: [
                  Shadow(
                    offset: Offset(1, 1),
                    color: Colors.black54,
                    blurRadius: 4,
                  )
                ],
              ),
            ),
            SizedBox(height: 10),
            Text(
              "Aint no way ts so tuff",
              style: TextStyle(
                fontSize: 22,
                color: Colors.white,
                fontFamily: "Grandson",
                shadows: [
                  Shadow(
                    offset: Offset(1, 1),
                    color: Colors.blue,
                    blurRadius: 2,
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
