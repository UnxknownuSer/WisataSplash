import 'package:flutter/material.dart';
import 'package:wisatpong/helpers/user_info.dart';
import 'package:wisatpong/ui/login_page.dart';
import 'package:wisatpong/ui/splashscreen_page.dart';
import 'package:wisatpong/ui/wisata_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Widget page = const Center(child: CircularProgressIndicator());

  @override
  void initState() {
    super.initState();
    isLogin();
  }

  void isLogin() async {
    var token = await UserInfo().getToken();
    if (token != null) {
      setState(() {
        page = const WisataPage();
      });
    } else {
      setState(() {
        page = const SplashScreenPage();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pemesanan Tiket Wisata',
      debugShowCheckedModeBanner: false,
      home: page,
    );
  }
}
